package com.follow.clash

import com.follow.clash.common.GlobalState
import com.follow.clash.models.HostExit
import com.follow.clash.models.HostRun
import com.follow.clash.models.HostUpdate
import com.follow.clash.models.SharedState
import com.follow.clash.plugins.UpdateLiveUpdate
import com.follow.clash.service.ServiceConfig
import com.follow.clash.service.models.LiveExit

internal data class LiveNotice(
    val state: String,
    val title: String? = null,
    val text: String? = null,
    val shortText: String? = null,
    val received: Long? = null,
    val total: Long? = null,
)

internal val CLEAR_LIVE_NOTICE = LiveNotice("clear")

/** The service's live activities, driven by the host so they outlast the Flutter UI. */
internal class LiveActivity(
    private val updates: UpdateLiveUpdate = UpdateLiveUpdate(GlobalState.application),
) {
    private var shown: LiveNotice? = null

    fun apply(shared: SharedState, run: HostRun, exit: HostExit, update: HostUpdate?) {
        val live = shared.liveUpdates
        val showing = live && run.running && !run.suspended
        ServiceConfig.updateLiveExit(
            if (showing) LiveExit(exit.countryCode, exit.ip, exit.node) else LiveExit(),
        )
        val notice = if (live) liveNoticeOf(shared, update) else CLEAR_LIVE_NOTICE
        if (notice == shown) return
        shown = notice
        updates.update(
            state = notice.state,
            title = notice.title,
            text = notice.text,
            shortText = notice.shortText,
            received = notice.received,
            total = notice.total,
        )
    }

}

internal fun liveNoticeOf(shared: SharedState, update: HostUpdate?): LiveNotice {
    if (update == null) return CLEAR_LIVE_NOTICE
    val available = update.available
    return when {
        update.state == "downloading" -> {
            val version = versionOf(update.tag)
            val total = update.total?.takeIf { it > 0 }
            val percent = total?.let { ((update.received * 100) / it).coerceIn(0, 100).toInt() }
            LiveNotice(
                state = "downloading",
                title = shared.updateDownloading,
                text = if (percent != null) "$version · $percent%" else version,
                shortText = if (percent != null) "$percent%" else version,
                received = update.received,
                total = total,
            )
        }
        update.state == "ready" -> {
            val version = versionOf(update.tag)
            LiveNotice(
                state = "ready",
                title = shared.updateReady,
                text = "$version · ${shared.updateReadyTip}",
                shortText = shared.updateReady,
            )
        }
        update.state == "idle" && available != null -> LiveNotice(
            state = "available",
            title = shared.discoverNewVersion,
            text = shared.updateAvailable.replace("{version}", versionOf(available)),
            shortText = shared.updateLabel,
        )
        else -> CLEAR_LIVE_NOTICE
    }
}

private fun versionOf(tag: String): String = tag.removePrefix("v").replace('+', '.')
