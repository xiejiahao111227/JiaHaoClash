package com.follow.clash.service.models

data class NotificationParams(
    val title: String = "嘉豪Clash",
    val stopText: String = "STOP",
    val onlyStatisticsProxy: Boolean = false,
    val showStopAction: Boolean = true,
    val pause: PauseNotice? = null,
    val liveUpdates: Boolean = true,
)

/** Where traffic leaves by, told to the service for the live activity while a run is on. */
data class LiveExit(
    val countryCode: String = "",
    val ip: String = "",
    val node: String = "",
)

/** What is said in place of the title and the speed while the run is paused. */
data class PauseNotice(
    val title: String,
    val text: String,
    /** Null where the run cannot be resumed on this network. */
    val resumeText: String?,
)
