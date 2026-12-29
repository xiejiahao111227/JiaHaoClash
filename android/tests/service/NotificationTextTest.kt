package com.follow.clash.service

import com.follow.clash.service.modules.islandTexts
import org.junit.Assert.assertEquals
import org.junit.Test

class NotificationTextTest {
    @Test
    fun `island shows the selected node beside the region and speed`() {
        val texts = islandTexts(
            node = "Tokyo 01",
            region = "🇯🇵 JP",
            speed = "↑ 1.0 MB/s ↓ 2.0 MB/s",
        )

        assertEquals("Tokyo 01 · 🇯🇵 JP · ↑ 1.0 MB/s ↓ 2.0 MB/s", texts.content)
        assertEquals("Tokyo 01", texts.critical)
    }

    @Test
    fun `island falls back to the region then the speed without a node`() {
        val region = islandTexts(
            node = "  ",
            region = "🇯🇵 JP",
            speed = "↑ 0 B/s ↓ 0 B/s",
        )
        assertEquals("🇯🇵 JP · ↑ 0 B/s ↓ 0 B/s", region.content)
        assertEquals("🇯🇵 JP", region.critical)

        val speed = islandTexts(node = "", region = "", speed = "↑ 0 B/s ↓ 0 B/s")
        assertEquals("↑ 0 B/s ↓ 0 B/s", speed.content)
        assertEquals("↑ 0 B/s ↓ 0 B/s", speed.critical)
    }

    @Test
    fun `island trims the node name and keeps it without a region`() {
        val texts = islandTexts(
            node = "  DIRECT  ",
            region = "",
            speed = "↑ 0 B/s ↓ 0 B/s",
        )

        assertEquals("DIRECT · ↑ 0 B/s ↓ 0 B/s", texts.content)
        assertEquals("DIRECT", texts.critical)
    }
}
