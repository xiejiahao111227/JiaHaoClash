package com.follow.clash.models

import com.google.gson.JsonObject

data class SharedState(
    val startTip: String = "Starting VPN...",
    val stopTip: String = "Stopping VPN...",
    val currentProfileName: String = "FlClash",
    val stopText: String = "Stop",
    val onlyStatisticsProxy: Boolean = false,
    val showStopAction: Boolean = true,
    val mitm: Boolean = false,
    /** With `{network}` where its name goes. */
    val pausedOn: String = "Paused on {network}",
    val resumesOnLeave: String = "Runs again once you leave",
    val keepRunning: String = "Keep running",
    val suspended: String = "Paused",
    val running: String = "Running",
    val notRunning: String = "Not running",
    val cellularNetwork: String = "Mobile network",
    val wiredNetwork: String = "Wired network",
    val liveUpdates: Boolean = true,
    val discoverNewVersion: String = "New version found",
    val updateAvailable: String = "Version {version} is available. Tap to open the app.",
    val updateDownloading: String = "Downloading update",
    val updateReady: String = "Update ready",
    val updateReadyTip: String = "The update has downloaded. Tap to install it.",
    val updateLabel: String = "Update",
)

/**
 * What a start without Flutter takes from the preferences: the shared state, and the setup an app from
 * before saved, which the Core runs only for a home where it has saved none.
 */
data class StoredState(val shared: SharedState = SharedState(), val legacySetup: JsonObject? = null)
