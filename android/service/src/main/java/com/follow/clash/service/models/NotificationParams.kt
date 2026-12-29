package com.follow.clash.service.models

data class NotificationParams(
    val title: String = "嘉豪Clash",
    val stopText: String = "STOP",
    val onlyStatisticsProxy: Boolean = false,
    val showStopAction: Boolean = true,
    val liveUpdates: Boolean = true,
    val exitCountryCode: String = "",
    val exitIp: String = "",
    val exitNodeName: String = "",
)
