package com.follow.clash.plugins

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import com.follow.clash.MainActivity
import com.follow.clash.R

internal class UpdateLiveUpdate(
    private val application: Context,
) {
    private val notifications get() = NotificationManagerCompat.from(application)

    private val contentIntent by lazy {
        val intent = Intent(application, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        PendingIntent.getActivity(
            application,
            NOTIFICATION_ID,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    fun update(
        state: String,
        title: String?,
        text: String?,
        shortText: String?,
        received: Long?,
        total: Long?,
    ): Boolean {
        if (state == STATE_CLEAR) {
            notifications.cancel(NOTIFICATION_ID)
            return true
        }
        if (state != STATE_AVAILABLE && state != STATE_DOWNLOADING && state != STATE_READY) {
            return false
        }
        if (!canPromote()) {
            notifications.cancel(NOTIFICATION_ID)
            return false
        }
        ensureChannel()
        val appName = application.applicationInfo
            .loadLabel(application.packageManager)
            .toString()
        val builder = NotificationCompat.Builder(application, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_update)
            .setContentIntent(contentIntent)
            .setCategory(NotificationCompat.CATEGORY_PROGRESS)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setOnlyAlertOnce(true)
            .setOngoing(true)
            .setShowWhen(false)
            .setSubText(appName)
            .setRequestPromotedOngoing(true)
            .setContentTitle(title ?: appName)
            .setContentText(text ?: appName)
        val critical = shortText?.takeIf { it.isNotBlank() }
            ?: text?.takeIf { it.isNotBlank() }
            ?: appName
        builder.setShortCriticalText(critical)
        when (state) {
            STATE_AVAILABLE -> {
                builder
                    .setProgress(0, 0, true)
                    .setStyle(
                        NotificationCompat.ProgressStyle()
                            .setProgressIndeterminate(true)
                            .setStyledByProgress(true),
                    )
            }

            STATE_DOWNLOADING -> {
                val known = received != null && total != null && total > 0
                val percent = if (known) {
                    ((received!! * 100) / total!!).coerceIn(0L, 100L).toInt()
                } else {
                    0
                }
                builder
                    .setProgress(100, percent, !known)
                    .setStyle(
                        NotificationCompat.ProgressStyle()
                            .setProgress(percent)
                            .setProgressIndeterminate(!known)
                            .setStyledByProgress(true),
                    )
            }

            STATE_READY -> {
                builder
                    .setProgress(100, 100, false)
                    .setStyle(
                        NotificationCompat.ProgressStyle()
                            .setProgress(100)
                            .setProgressIndeterminate(false)
                            .setStyledByProgress(true),
                    )
            }
        }
        notifications.notify(NOTIFICATION_ID, builder.build())
        return true
    }

    private fun canPromote(): Boolean {
        if (Build.VERSION.SDK_INT < 36) return false
        return runCatching {
            notifications.areNotificationsEnabled() &&
                notifications.canPostPromotedNotifications()
        }.getOrDefault(false)
    }

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager =
            application.getSystemService(NotificationManager::class.java) ?: return
        if (manager.getNotificationChannel(CHANNEL_ID) != null) return
        val appName = application.applicationInfo
            .loadLabel(application.packageManager)
            .toString()
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                "$appName 更新",
                NotificationManager.IMPORTANCE_LOW,
            ).apply { setShowBadge(false) },
        )
    }

    companion object {
        const val NOTIFICATION_ID = 2
        private const val CHANNEL_ID = "FlClashUpdate"
        private const val STATE_AVAILABLE = "available"
        private const val STATE_DOWNLOADING = "downloading"
        private const val STATE_READY = "ready"
        private const val STATE_CLEAR = "clear"
    }
}
