package com.example.ui.components

import android.content.Context
import android.graphics.Rect
import android.text.InputType
import android.view.KeyCharacterMap
import android.view.KeyEvent
import android.view.View
import android.view.inputmethod.BaseInputConnection
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputConnection
import android.view.inputmethod.InputMethodManager
import com.example.ui.viewmodel.TerminalViewModel

/**
 * Lightweight invisible View that bridges Android's IME (InputConnection) and hardware
 * keyboard events directly into the live SSH PTY stream, allowing native shell
 * autocomplete (zsh-autosuggestions, fish, bash tab completion) inside the terminal.
 */
class TerminalInputView(context: Context) : View(context) {

    var onSendText: (String) -> Unit = {}
    var onSendBytes: (ByteArray) -> Unit = {}
    var onTerminalFocusChanged: (Boolean) -> Unit = {}

    init {
        isFocusable = true
        isFocusableInTouchMode = true
    }

    fun focusAndShowKeyboard() {
        requestFocus()
        post {
            val imm = context.getSystemService(Context.INPUT_METHOD_SERVICE) as? InputMethodManager
            imm?.showSoftInput(this, InputMethodManager.SHOW_IMPLICIT)
        }
    }

    fun hideKeyboard() {
        val imm = context.getSystemService(Context.INPUT_METHOD_SERVICE) as? InputMethodManager
        imm?.hideSoftInputFromWindow(windowToken, 0)
    }

    override fun onFocusChanged(gainFocus: Boolean, direction: Int, previouslyFocusedRect: Rect?) {
        super.onFocusChanged(gainFocus, direction, previouslyFocusedRect)
        onTerminalFocusChanged(gainFocus)
    }

    override fun onCheckIsTextEditor(): Boolean = true

    override fun onCreateInputConnection(outAttrs: EditorInfo): InputConnection {
        outAttrs.inputType = InputType.TYPE_NULL
        outAttrs.imeOptions =
            EditorInfo.IME_FLAG_NO_EXTRACT_UI or
                EditorInfo.IME_FLAG_NO_FULLSCREEN or
                EditorInfo.IME_ACTION_NONE
        return TerminalInputConnection(this)
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        if (handleTerminalKeyEvent(event)) return true
        return super.onKeyDown(keyCode, event)
    }

    internal fun handleTerminalKeyEvent(event: KeyEvent): Boolean {
        if (event.action != KeyEvent.ACTION_DOWN) {
            return false
        }

        val mapped = mapKeyCodeToAnsi(
            keyCode = event.keyCode,
            unicodeChar = event.unicodeChar,
            baseUnicodeChar = event.getUnicodeChar(0),
            isCtrlPressed = event.isCtrlPressed,
            isAltPressed = event.isAltPressed
        ) ?: return false

        when (mapped) {
            is TerminalKeyPayload.Bytes -> onSendBytes(mapped.bytes)
            is TerminalKeyPayload.Text -> onSendText(mapped.text)
        }
        return true
    }

    private inner class TerminalInputConnection(
        targetView: View
    ) : BaseInputConnection(targetView, false) {

        private var composingText: String = ""

        private fun replaceComposingWith(newText: CharSequence?) {
            val target = newText?.toString().orEmpty()
            var common = 0
            val minLen = minOf(composingText.length, target.length)
            while (common < minLen && composingText[common] == target[common]) {
                common++
            }
            val backspaces = composingText.length - common
            if (backspaces > 0) {
                onSendBytes(ByteArray(backspaces) { 0x7F.toByte() })
            }
            if (common < target.length) {
                onSendText(target.substring(common))
            }
            composingText = target
        }

        override fun setComposingText(text: CharSequence?, newCursorPosition: Int): Boolean {
            replaceComposingWith(text)
            return true
        }

        override fun finishComposingText(): Boolean {
            composingText = ""
            return true
        }

        override fun commitText(text: CharSequence?, newCursorPosition: Int): Boolean {
            if (composingText.isNotEmpty()) {
                replaceComposingWith(text)
                composingText = ""
            } else {
                val str = text?.toString().orEmpty()
                if (str.isNotEmpty()) {
                    onSendText(str)
                }
            }
            return true
        }

        override fun deleteSurroundingText(beforeLength: Int, afterLength: Int): Boolean {
            if (beforeLength > 0) {
                if (composingText.isNotEmpty()) {
                    val drop = beforeLength.coerceAtMost(composingText.length)
                    composingText = composingText.dropLast(drop)
                }
                onSendBytes(ByteArray(beforeLength) { 0x7F.toByte() })
            }
            return true
        }

        override fun deleteSurroundingTextInCodePoints(beforeLength: Int, afterLength: Int): Boolean {
            return deleteSurroundingText(beforeLength, afterLength)
        }

        override fun performEditorAction(editorAction: Int): Boolean {
            composingText = ""
            onSendBytes(byteArrayOf(0x0D))
            return true
        }

        override fun sendKeyEvent(event: KeyEvent): Boolean {
            if (event.action == KeyEvent.ACTION_DOWN) {
                if (handleTerminalKeyEvent(event)) {
                    composingText = ""
                    return true
                }
            } else if (event.action == KeyEvent.ACTION_UP) {
                val mapped = mapKeyCodeToAnsi(
                    keyCode = event.keyCode,
                    unicodeChar = event.unicodeChar,
                    baseUnicodeChar = event.getUnicodeChar(0),
                    isCtrlPressed = event.isCtrlPressed,
                    isAltPressed = event.isAltPressed
                )
                if (mapped != null) return true
            }
            return super.sendKeyEvent(event)
        }
    }

    internal sealed interface TerminalKeyPayload {
        data class Bytes(val bytes: ByteArray) : TerminalKeyPayload
        data class Text(val text: String) : TerminalKeyPayload
    }

    companion object {
        internal fun mapKeyCodeToAnsi(
            keyCode: Int,
            unicodeChar: Int,
            baseUnicodeChar: Int,
            isCtrlPressed: Boolean,
            isAltPressed: Boolean
        ): TerminalKeyPayload? {
            when (keyCode) {
                KeyEvent.KEYCODE_CTRL_LEFT,
                KeyEvent.KEYCODE_CTRL_RIGHT,
                KeyEvent.KEYCODE_SHIFT_LEFT,
                KeyEvent.KEYCODE_SHIFT_RIGHT,
                KeyEvent.KEYCODE_ALT_LEFT,
                KeyEvent.KEYCODE_ALT_RIGHT,
                KeyEvent.KEYCODE_META_LEFT,
                KeyEvent.KEYCODE_META_RIGHT,
                KeyEvent.KEYCODE_CAPS_LOCK,
                KeyEvent.KEYCODE_NUM_LOCK,
                KeyEvent.KEYCODE_SCROLL_LOCK -> return null

                KeyEvent.KEYCODE_ENTER,
                KeyEvent.KEYCODE_NUMPAD_ENTER -> return TerminalKeyPayload.Bytes(byteArrayOf(0x0D))
                KeyEvent.KEYCODE_DEL -> return TerminalKeyPayload.Bytes(byteArrayOf(0x7F))
                KeyEvent.KEYCODE_FORWARD_DEL -> return TerminalKeyPayload.Text("\u001B[3~")
                KeyEvent.KEYCODE_TAB -> return TerminalKeyPayload.Bytes(byteArrayOf(0x09))
                KeyEvent.KEYCODE_ESCAPE -> return TerminalKeyPayload.Bytes(byteArrayOf(0x1B))
                KeyEvent.KEYCODE_DPAD_UP -> return TerminalKeyPayload.Text("\u001B[A")
                KeyEvent.KEYCODE_DPAD_DOWN -> return TerminalKeyPayload.Text("\u001B[B")
                KeyEvent.KEYCODE_DPAD_RIGHT -> return TerminalKeyPayload.Text("\u001B[C")
                KeyEvent.KEYCODE_DPAD_LEFT -> return TerminalKeyPayload.Text("\u001B[D")
                KeyEvent.KEYCODE_MOVE_HOME -> return TerminalKeyPayload.Text("\u001B[H")
                KeyEvent.KEYCODE_MOVE_END -> return TerminalKeyPayload.Text("\u001B[F")
                KeyEvent.KEYCODE_PAGE_UP -> return TerminalKeyPayload.Text("\u001B[5~")
                KeyEvent.KEYCODE_PAGE_DOWN -> return TerminalKeyPayload.Text("\u001B[6~")
            }

            if (isCtrlPressed && baseUnicodeChar > 0) {
                val ctrlByte = TerminalViewModel.toControlByte(baseUnicodeChar.toChar())
                if (ctrlByte != null) {
                    return TerminalKeyPayload.Bytes(byteArrayOf(ctrlByte))
                }
            }

            if (unicodeChar > 0 && (unicodeChar and KeyCharacterMap.COMBINING_ACCENT) == 0) {
                val str = String(Character.toChars(unicodeChar))
                return if (isAltPressed) {
                    TerminalKeyPayload.Text("\u001B$str")
                } else {
                    TerminalKeyPayload.Text(str)
                }
            }

            return null
        }
    }
}
