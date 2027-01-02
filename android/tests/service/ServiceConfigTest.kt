package com.follow.clash.service

import com.follow.clash.service.models.LiveExit
import com.follow.clash.service.models.NotificationParams
import kotlinx.coroutines.test.runTest
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotSame
import org.junit.Assert.assertSame
import org.junit.Test

class ServiceConfigTest {
    @Test
    fun `notification params default to the app name and stop label`() {
        val defaults = NotificationParams()

        assertEquals("嘉豪Clash", defaults.title)
        assertEquals("STOP", defaults.stopText)
        assertEquals(false, defaults.onlyStatisticsProxy)
        assertEquals(true, defaults.showStopAction)
        assertEquals(true, defaults.liveUpdates)
    }

    @Test
    fun `updateNotificationParams emits through the state flow`() = runTest {
        val params = NotificationParams(
            title = "Profile",
            stopText = "Halt",
            onlyStatisticsProxy = true,
        )

        ServiceConfig.updateNotificationParams(params)

        assertSame(params, ServiceConfig.notificationParams.value)
    }

    @Test
    fun `notification params state flow keeps the newest value`() = runTest {
        val first = NotificationParams(title = "first")
        val second = NotificationParams(title = "second")

        ServiceConfig.updateNotificationParams(first)
        ServiceConfig.updateNotificationParams(second)

        assertSame(second, ServiceConfig.notificationParams.value)
        assertNotSame(first, ServiceConfig.notificationParams.value)
    }

    @Test
    fun `live exit emits through the state flow`() = runTest {
        val exit = LiveExit(countryCode = "JP", ip = "203.0.113.8", node = "Tokyo 01")

        ServiceConfig.updateLiveExit(exit)

        assertSame(exit, ServiceConfig.liveExit.value)
    }
}
