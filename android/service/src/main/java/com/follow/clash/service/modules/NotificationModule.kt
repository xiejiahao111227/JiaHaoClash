package com.follow.clash.service.modules

import android.app.Notification.FOREGROUND_SERVICE_IMMEDIATE
import android.app.Service
import android.app.Service.STOP_FOREGROUND_REMOVE
import android.content.Intent
import android.os.Build
import android.os.PowerManager
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.getSystemService
import com.follow.clash.common.Components
import com.follow.clash.common.GlobalState
import com.follow.clash.common.QuickAction
import com.follow.clash.common.ensureNotificationChannel
import com.follow.clash.common.quickIntent
import com.follow.clash.common.receiveBroadcastFlow
import com.follow.clash.common.startForeground
import com.follow.clash.common.toPendingIntent
import com.follow.clash.service.R
import com.follow.clash.service.ServiceConfig
import com.follow.clash.service.idleSpeedText
import com.follow.clash.service.speedTexts
import com.follow.clash.service.models.LiveExit
import com.follow.clash.service.models.NotificationParams
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.flatMapLatest
import kotlinx.coroutines.flow.flowOf
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import java.util.Locale

private data class ExtendedNotificationParams(
    val title: String,
    val stopText: String,
    val showStopAction: Boolean,
    val contentText: String,
    val isPaused: Boolean,
    val resumeText: String?,
    val liveUpdates: Boolean,
    val exitCountryCode: String,
    val exitIp: String,
    val exitNodeName: String,
)

private fun NotificationParams.extended(speedText: String) = ExtendedNotificationParams(
    title = pause?.title ?: title,
    stopText = stopText,
    showStopAction = showStopAction,
    contentText = pause?.text ?: speedText,
    isPaused = pause != null,
    resumeText = pause?.resumeText,
    liveUpdates = liveUpdates,
    exitCountryCode = "",
    exitIp = "",
    exitNodeName = "",
)

private fun ExtendedNotificationParams.withExit(exit: LiveExit) = copy(
    exitCountryCode = exit.countryCode,
    exitIp = exit.ip,
    exitNodeName = exit.node,
)

private fun countryFlag(code: String): String =
    String(Character.toChars(0x1F1E6 + (code[0] - 'A'))) +
        String(Character.toChars(0x1F1E6 + (code[1] - 'A')))

private fun ExtendedNotificationParams.regionLabel(): String {
    val code = exitCountryCode.trim().uppercase(Locale.ROOT)
    if (code.length != 2 || code.any { it !in 'A'..'Z' }) return ""
    return "${countryFlag(code)} $code"
}

internal data class IslandTexts(val content: String, val critical: String)

internal fun islandTexts(node: String, region: String, speed: String): IslandTexts {
    val nodeLabel = node.trim()
    val content = listOfNotNull(
        nodeLabel.takeIf { it.isNotEmpty() },
        region.takeIf { it.isNotEmpty() },
        speed,
    ).joinToString(" · ")
    val critical = nodeLabel.ifEmpty { region }.ifEmpty { speed }
    return IslandTexts(content = content, critical = critical)
}

@OptIn(ExperimentalCoroutinesApi::class)
internal class NotificationModule(
    private val service: Service,
    private val scope: CoroutineScope,
) : ServiceModule {
    override fun start() {
        service.ensureNotificationChannel()
        update(
            ServiceConfig.notificationParams.value
                .extended(idleSpeedText)
                .withExit(ServiceConfig.liveExit.value),
        )
        scope.launch {
            // Some ROMs, vivo's among them, drop updates posted behind the
            // keyguard, so unlocking restarts the loop to post once more.
            // SystemUI, an app, sends USER_PRESENT, which a receiver that is
            // not exported never gets; all three actions are protected.
            service.receiveBroadcastFlow(exported = true) {
                addAction(Intent.ACTION_SCREEN_ON)
                addAction(Intent.ACTION_SCREEN_OFF)
                addAction(Intent.ACTION_USER_PRESENT)
            }.map { intent ->
                intent.action != Intent.ACTION_SCREEN_OFF
            }.onStart {
                emit(isScreenOn())
            }.collectLatest { screenOn ->
                if (!screenOn) return@collectLatest
                val params = ServiceConfig.notificationParams
                params.map { current -> current.onlyStatisticsProxy.takeIf { current.pause == null } }
                    .distinctUntilChanged()
                    .flatMapLatest { of -> of?.let(::speedTexts) ?: flowOf(idleSpeedText) }
                    .combine(params) { speedText, current -> current.extended(speedText) }
                    .combine(ServiceConfig.liveExit) { current, exit -> current.withExit(exit) }
                    .distinctUntilChanged()
                    .collect(::update)
            }
        }
    }

    private fun isScreenOn() =
        service.getSystemService<PowerManager>()?.isInteractive ?: true

    private val notificationBuilder: NotificationCompat.Builder by lazy {
        val intent = Intent().setComponent(Components.mainActivity)

        NotificationCompat.Builder(
            service,
            GlobalState.NOTIFICATION_CHANNEL,
        ).apply {
            setContentTitle("FlClash")
            setContentIntent(intent.toPendingIntent)
            setPriority(NotificationCompat.PRIORITY_LOW)
            setCategory(NotificationCompat.CATEGORY_SERVICE)
            setOngoing(true)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                foregroundServiceBehavior = FOREGROUND_SERVICE_IMMEDIATE
            }
            setShowWhen(true)
            setOnlyAlertOnce(true)
        }
    }

    private val resumeIntent by lazy { QuickAction.RESUME.quickIntent.toPendingIntent }
    private val stopIntent by lazy { QuickAction.STOP.quickIntent.toPendingIntent }
    private val liveUpdateStartedAt = System.currentTimeMillis()

    private fun canPostPromotedNotifications(): Boolean =
        Build.VERSION.SDK_INT >= 36 && runCatching {
            NotificationManagerCompat.from(service).canPostPromotedNotifications()
        }.getOrDefault(false)

    private fun update(params: ExtendedNotificationParams) {
        val promoted = params.liveUpdates && !params.isPaused && canPostPromotedNotifications()
        val region = params.regionLabel()
        val island = islandTexts(
            node = params.exitNodeName,
            region = region,
            speed = params.contentText,
        )
        val appName = service.getString(com.follow.clash.common.R.string.app_name)
        val detail = listOfNotNull(
            appName,
            params.exitIp.trim().takeIf { it.isNotEmpty() },
        ).joinToString(" · ")
        service.startForeground(
            with(notificationBuilder) {
                setSmallIcon(if (params.isPaused) R.drawable.ic_paused else R.drawable.ic_service)
                setContentTitle(params.title)
                setContentText(params.contentText)
                clearActions()
                params.resumeText?.let { addAction(0, it, resumeIntent) }
                if (params.showStopAction) {
                    addAction(0, params.stopText, stopIntent)
                }
                if (promoted) {
                    setWhen(liveUpdateStartedAt)
                    setUsesChronometer(true)
                    setContentText(island.content)
                    setSubText(detail)
                    setShortCriticalText(island.critical)
                    setStyle(
                        NotificationCompat.ProgressStyle()
                            .setProgressIndeterminate(true)
                            .setStyledByProgress(true),
                    )
                    setRequestPromotedOngoing(true)
                } else {
                    setUsesChronometer(false)
                    setSubText(null)
                    setRequestPromotedOngoing(false)
                    setStyle(null)
                    setShortCriticalText("")
                }
                build()
            },
        )
    }

    override fun stop() {
        service.stopForeground(STOP_FOREGROUND_REMOVE)
    }
}
