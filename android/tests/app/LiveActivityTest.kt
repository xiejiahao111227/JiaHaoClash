package com.follow.clash

import com.follow.clash.models.HostUpdate
import com.follow.clash.models.SharedState
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LiveActivityTest {
    private val shared = SharedState()

    @Test
    fun `download progress is shown with version and percent`() {
        val notice = liveNoticeOf(
            shared,
            HostUpdate(state = "downloading", tag = "v1.2.2-pre.1", received = 50, total = 100),
        )

        assertEquals("downloading", notice.state)
        assertEquals("1.2.2-pre.1 · 50%", notice.text)
        assertEquals("50%", notice.shortText)
        assertEquals(50L, notice.received)
        assertEquals(100L, notice.total)
    }

    @Test
    fun `unknown total keeps the download indeterminate`() {
        val notice = liveNoticeOf(
            shared,
            HostUpdate(state = "downloading", tag = "v1.2.2", received = 1024, total = null),
        )

        assertEquals("1.2.2", notice.text)
        assertEquals("1.2.2", notice.shortText)
        assertNull(notice.total)
    }

    @Test
    fun `an offered release uses the localized template and drops its prefix`() {
        val notice = liveNoticeOf(shared, HostUpdate(state = "idle", available = "v1.2.2-pre.1"))

        assertEquals("available", notice.state)
        assertEquals("New version found", notice.title)
        assertEquals("Version 1.2.2-pre.1 is available. Tap to open the app.", notice.text)
        assertEquals("Update", notice.shortText)
    }

    @Test
    fun `ready is shown and an idle update without an offer clears`() {
        assertEquals("ready", liveNoticeOf(shared, HostUpdate(state = "ready", tag = "v1.2.2")).state)
        assertEquals("clear", liveNoticeOf(shared, HostUpdate(state = "idle")).state)
        assertEquals("clear", liveNoticeOf(shared, null).state)
    }
}
