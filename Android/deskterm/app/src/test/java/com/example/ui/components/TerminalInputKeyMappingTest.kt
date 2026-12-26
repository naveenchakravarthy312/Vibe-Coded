package com.example.ui.components

import android.view.KeyEvent
import com.example.ui.components.TerminalInputView.TerminalKeyPayload
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class TerminalInputKeyMappingTest {

    @Test
    fun testControlAndNavigationKeyMappings() {
        val enter = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_ENTER, 0, 0, false, false)
        assertTrue(enter is TerminalKeyPayload.Bytes)
        assertArrayEquals(byteArrayOf(0x0D), (enter as TerminalKeyPayload.Bytes).bytes)

        val del = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_DEL, 0, 0, false, false)
        assertArrayEquals(byteArrayOf(0x7F), (del as TerminalKeyPayload.Bytes).bytes)

        val tab = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_TAB, 0, 0, false, false)
        assertArrayEquals(byteArrayOf(0x09), (tab as TerminalKeyPayload.Bytes).bytes)

        val esc = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_ESCAPE, 0, 0, false, false)
        assertArrayEquals(byteArrayOf(0x1B), (esc as TerminalKeyPayload.Bytes).bytes)

        val right = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_DPAD_RIGHT, 0, 0, false, false)
        assertEquals(TerminalKeyPayload.Text("\u001B[C"), right)

        val up = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_DPAD_UP, 0, 0, false, false)
        assertEquals(TerminalKeyPayload.Text("\u001B[A"), up)
    }

    @Test
    fun testCtrlAndAltPrintableKeyMappings() {
        val ctrlR = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_R, 0, 'r'.code, true, false)
        assertTrue(ctrlR is TerminalKeyPayload.Bytes)
        assertArrayEquals(byteArrayOf(0x12), (ctrlR as TerminalKeyPayload.Bytes).bytes)

        val altF = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_F, 'f'.code, 'f'.code, false, true)
        assertEquals(TerminalKeyPayload.Text("\u001Bf"), altF)

        val plainA = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_A, 'a'.code, 'a'.code, false, false)
        assertEquals(TerminalKeyPayload.Text("a"), plainA)

        val modifierOnly = TerminalInputView.mapKeyCodeToAnsi(KeyEvent.KEYCODE_SHIFT_LEFT, 0, 0, false, false)
        assertNull(modifierOnly)
    }
}
