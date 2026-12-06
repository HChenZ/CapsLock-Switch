#Requires AutoHotkey v2.0  ; 强制使用 v2.0 版本
; CapsLock 短按切换中英文，长按切换大小写

; 自动以管理员权限运行
if !A_IsAdmin {
    Run '*RunAs "' A_ScriptFullPath '"'
    ExitApp
}

#SingleInstance Force
SendMode "Input"
SetWorkingDir(A_ScriptDir)

*CapsLock:: {
    if KeyWait("CapsLock", "T0.3") {
        Send("^{Space}")  ; 短按
    } else {
        SetCapsLockState(GetKeyState("CapsLock", "T") ? "Off" : "On")  ; 长按
        KeyWait("CapsLock", "T3")
    }
}
