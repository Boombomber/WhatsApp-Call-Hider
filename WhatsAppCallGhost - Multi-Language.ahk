#Requires AutoHotkey v2.0
#SingleInstance Force
SetTitleMatchMode(2)

global ghostWin := 0
global toastGui := 0
global regPath := "HKEY_CURRENT_USER\Software\WhatsAppGhost"
global currentHotkey := RegRead(regPath, "Hotkey", "F8")
global useWin := Integer(RegRead(regPath, "UseWin", 0))
global showToasts := Integer(RegRead(regPath, "ShowToasts", 1))
global lang := RegRead(regPath, "Lang", "DE")
global pendingHotkey := StrReplace(currentHotkey, "#", "")
global activeHook := 0

OnExit(CleanExit)

myGui := Gui("-Caption +Border +MinimizeBox", "WhatsApp Ghost")
myGui.BackColor := "18181B"
myGui.MarginX := 24
myGui.MarginY := 20
myGui.OnEvent("Close", (*) => ForceQuit())

; Header: Title + Custom Drawn Flag Button + Minimize + Close
myGui.SetFont("s12 Bold cFFFFFF", "Segoe UI")
titleTxt := myGui.Add("Text", "w157 h24 +0x200", "WhatsApp Ghost")

; Outlined button container (34x22) centered vertically with the title
btnLangBorder := myGui.Add("Text", "x+4 yp+1 w34 h22 Background3F3F46")
btnLang := myGui.Add("Picture", "xp+1 yp+1 w32 h20 +0xE") ; 0xE = SS_BITMAP
btnLang.OnEvent("Click", ToggleLanguage)

myGui.SetFont("s11 Bold cA1A1AA", "Segoe UI")
btnMin := myGui.Add("Text", "x+19 yp-2 w24 h24 Center +0x200", "—")
btnMin.OnEvent("Click", MinimizeGui)

btnCloseX := myGui.Add("Text", "x+4 yp w24 h24 Right +0x200", "✕")
btnCloseX.OnEvent("Click", (*) => ForceQuit())

myGui.SetFont("s9 Norm cA1A1AA", "Segoe UI")
lblSub := myGui.Add("Text", "xm y+8 w265", "")

; Custom Dark-Box for the Keybind
myGui.SetFont("s11 Bold c25D366", "Segoe UI")
cleanDisplay := StrReplace(currentHotkey, "#", "")
keyBox := myGui.Add("Text", "xm y+12 w265 h40 Center +0x200 Background27272A", FormatHotkeyName(cleanDisplay))
keyBox.OnEvent("Click", StartRecording)

; Custom Dark-Checkbox 1: Windows Key
myGui.SetFont("s10 Bold cFFFFFF", "Segoe UI")
winBox := myGui.Add("Text", "xm y+14 w20 h20 Center +0x200 " (useWin ? "Background25D366" : "Background27272A"), useWin ? "✓" : "")
winBox.OnEvent("Click", ToggleWinCheck)

myGui.SetFont("s9 Norm cE4E4E7", "Segoe UI")
winLbl := myGui.Add("Text", "x+10 yp w235 h20 +0x200", "")
winLbl.OnEvent("Click", ToggleWinCheck)

; Custom Dark-Checkbox 2: Popup Notifications
myGui.SetFont("s10 Bold cFFFFFF", "Segoe UI")
toastBox := myGui.Add("Text", "xm y+10 w20 h20 Center +0x200 " (showToasts ? "Background25D366" : "Background27272A"), showToasts ? "✓" : "")
toastBox.OnEvent("Click", ToggleToastCheck)

myGui.SetFont("s9 Norm cE4E4E7", "Segoe UI")
toastLbl := myGui.Add("Text", "x+10 yp w235 h20 +0x200", "")
toastLbl.OnEvent("Click", ToggleToastCheck)

; Modern WhatsApp-Green Save Button
myGui.SetFont("s10 Bold cFFFFFF", "Segoe UI")
btnSave := myGui.Add("Text", "xm y+18 w265 h36 Center +0x200 Background25D366", "")
btnSave.OnEvent("Click", SaveSettings)

OnMessage(0x0084, OnGuiHitTest)
ApplyLanguage()
RegisterGhostHotkey(currentHotkey)
ShowSettingsGui()

T(deText, enText) {
    global lang
    return (lang = "DE") ? deText : enText
}

ToggleLanguage(*) {
    global lang, regPath
    lang := (lang = "DE") ? "EN" : "DE"
    RegWrite(lang, "REG_SZ", regPath, "Lang")
    ApplyLanguage()
    ShowToast(T("Sprache: Deutsch", "Language: English"), "25D366", 1200, true)
}

ApplyLanguage() {
    global lang, activeHook, pendingHotkey
    UpdateFlagBitmap(lang)
    lblSub.Value := T("Klicke auf das Feld und drücke deinen Keybind:", "Click the box and press your keybind:")
    winLbl.Value := T("Zusätzlich Windows-Taste (Win) nutzen", "Use additional Windows key (Win)")
    toastLbl.Value := T("Popup-Hinweise anzeigen", "Show popup notifications")
    btnSave.Value := T("Keybind speichern", "Save keybind")

    if !IsObject(activeHook) {
        keyBox.Value := FormatHotkeyName(pendingHotkey)
    }

    A_TrayMenu.Delete()
    openTxt := T("Einstellungen öffnen", "Open settings")
    restTxt := T("Fenster wiederherstellen", "Restore window")
    exitTxt := T("Beenden", "Exit")

    A_TrayMenu.Add(openTxt, (*) => ShowSettingsGui())
    A_TrayMenu.Add(restTxt, (*) => RestoreWindow())
    A_TrayMenu.Add()
    A_TrayMenu.Add(exitTxt, (*) => ForceQuit())
    A_TrayMenu.Default := openTxt
}

UpdateFlagBitmap(code) {
    static hCurrentBmp := 0
    w := 32, h := 20
    hdc := DllCall("CreateCompatibleDC", "Ptr", 0, "Ptr")
    hbm := DllCall("CreateBitmap", "Int", w, "Int", h, "UInt", 1, "UInt", 32, "Ptr", 0, "Ptr")
    obm := DllCall("SelectObject", "Ptr", hdc, "Ptr", hbm, "Ptr")

    if (code = "DE") {
        FillRectColor(hdc, 0, 0, w, 7, 0x000000)
        FillRectColor(hdc, 0, 7, w, 14, 0x0000DD)
        FillRectColor(hdc, 0, 14, w, h, 0x00CEFF)
    } else {
        FillRectColor(hdc, 0, 0, w, h, 0x692401)
        DrawLineColor(hdc, 0, 0, w, h, 4, 0xFFFFFF)
        DrawLineColor(hdc, 0, h, w, 0, 4, 0xFFFFFF)
        DrawLineColor(hdc, 0, 0, w, h, 2, 0x2414C8)
        DrawLineColor(hdc, 0, h, w, 0, 2, 0x2414C8)
        FillRectColor(hdc, 13, 0, 19, h, 0xFFFFFF)
        FillRectColor(hdc, 0, 7, w, 13, 0xFFFFFF)
        FillRectColor(hdc, 14, 0, 18, h, 0x2414C8)
        FillRectColor(hdc, 0, 8, w, 12, 0x2414C8)
    }

    DllCall("SelectObject", "Ptr", hdc, "Ptr", obm)
    DllCall("DeleteDC", "Ptr", hdc)

    oldBmp := SendMessage(0x0172, 0, hbm, btnLang.Hwnd)
    if (oldBmp)
        DllCall("DeleteObject", "Ptr", oldBmp)
    if (hCurrentBmp && hCurrentBmp != hbm)
        DllCall("DeleteObject", "Ptr", hCurrentBmp)
    hCurrentBmp := hbm
}

FillRectColor(hdc, x1, y1, x2, y2, bgrColor) {
    rc := Buffer(16)
    NumPut("Int", x1, "Int", y1, "Int", x2, "Int", y2, rc)
    hBrush := DllCall("CreateSolidBrush", "UInt", bgrColor, "Ptr")
    DllCall("FillRect", "Ptr", hdc, "Ptr", rc, "Ptr", hBrush)
    DllCall("DeleteObject", "Ptr", hBrush)
}

DrawLineColor(hdc, x1, y1, x2, y2, thickness, bgrColor) {
    hPen := DllCall("CreatePen", "Int", 0, "Int", thickness, "UInt", bgrColor, "Ptr")
    oPen := DllCall("SelectObject", "Ptr", hdc, "Ptr", hPen, "Ptr")
    DllCall("MoveToEx", "Ptr", hdc, "Int", x1, "Int", y1, "Ptr", 0)
    DllCall("LineTo", "Ptr", hdc, "Int", x2, "Int", y2)
    DllCall("SelectObject", "Ptr", hdc, "Ptr", oPen)
    DllCall("DeleteObject", "Ptr", hPen)
}

ShowToast(msg, accentColor := "25D366", duration := 1400, forceShow := false) {
    global toastGui, showToasts
    if (!showToasts && !forceShow)
        return
    SetTimer(HideToast, 0)
    if IsObject(toastGui) {
        try toastGui.Destroy()
    }
    t := Gui("-Caption +AlwaysOnTop +ToolWindow +Border +E0x20")
    t.BackColor := "18181B"
    t.MarginX := 0
    t.MarginY := 0
    t.Add("Text", "w4 h32 Background" accentColor)
    t.SetFont("s9 Bold cFFFFFF", "Segoe UI")
    t.Add("Text", "x+12 yp h32 +0x200", msg "   ")
    t.Show("Hide AutoSize")
    t.GetPos(, , &w, &h)
    MonitorGetWorkArea(, , , &mRight, &mBottom)
    posX := mRight - w - 16
    posY := mBottom - h - 16
    t.Show("x" posX " y" posY " NoActivate")
    toastGui := t
    SetTimer(HideToast, -duration)
}

HideToast(*) {
    global toastGui
    if IsObject(toastGui) {
        try toastGui.Destroy()
        toastGui := 0
    }
}

ForceQuit(*) {
    global activeHook
    if IsObject(activeHook)
        activeHook.Stop()
    HideToast()
    RestoreWindow()
    A_IconHidden := true
    ExitApp()
}

CleanExit(*) {
    HideToast()
    RestoreWindow()
    A_IconHidden := true
}

OnGuiHitTest(wParam, lParam, msg, hwnd) {
    if (hwnd = myGui.Hwnd) {
        x := (lParam & 0xFFFF) << 48 >> 48
        y := (lParam >> 16) << 48 >> 48
        pt := Buffer(8)
        NumPut("Int", x, "Int", y, pt)
        DllCall("ScreenToClient", "Ptr", myGui.Hwnd, "Ptr", pt)
        cx := NumGet(pt, 0, "Int")
        cy := NumGet(pt, 4, "Int")
        ctrlHwnd := DllCall("ChildWindowFromPoint", "Ptr", myGui.Hwnd, "Int64", (cy << 32) | (cx & 0xFFFFFFFF), "Ptr")
        if (ctrlHwnd && ctrlHwnd != myGui.Hwnd && ctrlHwnd != titleTxt.Hwnd) {
            return 1
        }
        return 2
    }
}
ToggleWinCheck(*) {
    global useWin, currentHotkey, pendingHotkey, regPath
    oldUseWin := useWin
    useWin := !useWin
    winBox.Opt(useWin ? "Background25D366" : "Background27272A")
    winBox.Value := useWin ? "✓" : ""

    baseKey := (pendingHotkey != "") ? pendingHotkey : StrReplace(currentHotkey, "#", "")
    finalKey := useWin ? ("#" baseKey) : baseKey

    try Hotkey(currentHotkey, "Off")
    if RegisterGhostHotkey(finalKey) {
        currentHotkey := finalKey
        pendingHotkey := baseKey
        RegWrite(currentHotkey, "REG_SZ", regPath, "Hotkey")
        RegWrite(useWin, "REG_DWORD", regPath, "UseWin")
        ShowToast(T("Gespeichert: ", "Saved: ") FormatHotkeyName(currentHotkey), "25D366", 1400, true)
    } else {
        useWin := oldUseWin
        winBox.Opt(useWin ? "Background25D366" : "Background27272A")
        winBox.Value := useWin ? "✓" : ""
        try Hotkey(currentHotkey, ToggleGhostMode, "On")
        ShowToast(T("Taste von Windows blockiert", "Key blocked by Windows"), "EF4444", 1800, true)
    }
}

ToggleToastCheck(*) {
    global showToasts, regPath
    showToasts := !showToasts
    toastBox.Opt(showToasts ? "Background25D366" : "Background27272A")
    toastBox.Value := showToasts ? "✓" : ""
    RegWrite(showToasts, "REG_DWORD", regPath, "ShowToasts")
    if (!showToasts) {
        HideToast()
    }
}

ShowSettingsGui(*) {
    global activeHook, pendingHotkey, currentHotkey, useWin, showToasts
    if IsObject(activeHook)
        activeHook.Stop()
    pendingHotkey := StrReplace(currentHotkey, "#", "")
    keyBox.Opt("Background27272A c25D366")
    keyBox.Value := FormatHotkeyName(pendingHotkey)
    winBox.Opt(useWin ? "Background25D366" : "Background27272A")
    winBox.Value := useWin ? "✓" : ""
    toastBox.Opt(showToasts ? "Background25D366" : "Background27272A")
    toastBox.Value := showToasts ? "✓" : ""
    myGui.Show("AutoSize")
}

MinimizeGui(*) {
    global activeHook
    if IsObject(activeHook)
        activeHook.Stop()
    PostMessage(0x0112, 0xF020,,, myGui)
}

StartRecording(*) {
    global activeHook, pendingHotkey, currentHotkey
    if IsObject(activeHook)
        activeHook.Stop()
    try Hotkey(currentHotkey, "Off")
    keyBox.Opt("Background3F3F46 cFFFFFF")
    keyBox.Value := T("Drücke eine Taste...", "Press a key...")
    ih := InputHook("L1")
    ih.KeyOpt("{All}", "E")
    ih.KeyOpt("{LCtrl}{RCtrl}{LAlt}{RAlt}{LShift}{RShift}{LWin}{RWin}", "-E")
    activeHook := ih
    ih.Start()
    ih.Wait()
    if (ih.EndReason = "EndKey") {
        key := ih.EndKey
        if (key = "Escape") {
            pendingHotkey := StrReplace(currentHotkey, "#", "")
        } else {
            mods := ""
            if GetKeyState("Ctrl", "P")
                mods .= "^"
            if GetKeyState("Alt", "P")
                mods .= "!"
            if GetKeyState("Shift", "P")
                mods .= "+"
            pendingHotkey := mods . key
        }
    }
    keyBox.Opt("Background27272A c25D366")
    keyBox.Value := FormatHotkeyName(pendingHotkey)
    try Hotkey(currentHotkey, ToggleGhostMode, "On")
}

SaveSettings(*) {
    global currentHotkey, pendingHotkey, regPath, activeHook, useWin, showToasts
    if IsObject(activeHook)
        activeHook.Stop()
    if (pendingHotkey = "") {
        ShowToast(T("Erst Keybind wählen", "Select a keybind first"), "EF4444", 1400, true)
        return
    }
    finalKey := pendingHotkey
    if (useWin = 1 && !InStr(finalKey, "#")) {
        finalKey := "#" finalKey
    }
    try Hotkey(currentHotkey, "Off")
    SetTimer(() => ActivateNewHotkey(finalKey), -250)
}

ActivateNewHotkey(finalKey) {
    global currentHotkey, regPath, useWin, showToasts
    if RegisterGhostHotkey(finalKey) {
        currentHotkey := finalKey
        RegWrite(currentHotkey, "REG_SZ", regPath, "Hotkey")
        RegWrite(useWin, "REG_DWORD", regPath, "UseWin")
        RegWrite(showToasts, "REG_DWORD", regPath, "ShowToasts")
        ShowToast(T("Gespeichert: ", "Saved: ") FormatHotkeyName(currentHotkey), "25D366", 1400, true)
    } else {
        try Hotkey(currentHotkey, ToggleGhostMode, "On")
        ShowToast(T("Taste von Windows blockiert", "Key blocked by Windows"), "EF4444", 1800, true)
    }
}

RegisterGhostHotkey(keyStr) {
    try {
        Hotkey(keyStr, ToggleGhostMode, "On")
        return true
    } catch {
        return false
    }
}

FormatHotkeyName(keyStr) {
    global lang
    ctrlStr := (lang = "DE") ? "Strg + " : "Ctrl + "
    res := StrReplace(keyStr, "+", "Shift + ")
    res := StrReplace(res, "#", "Win + ")
    res := StrReplace(res, "^", ctrlStr)
    res := StrReplace(res, "!", "Alt + ")
    return StrUpper(SubStr(res, 1, 1)) . SubStr(res, 2)
}

ToggleGhostMode(*) {
    global ghostWin, currentHotkey
    if WinExist("ahk_id " myGui.Hwnd) && (WinGetMinMax("ahk_id " myGui.Hwnd) != -1) {
        MinimizeGui()
    }
    if (ghostWin != 0 && WinExist("ahk_id " ghostWin)) {
        RestoreWindow()
        ShowToast(T("Anruf sichtbar", "Call visible"), "25D366")
        return
    }
    MouseGetPos(, , &rawID)
    rootID := DllCall("GetAncestor", "Ptr", rawID, "UInt", 2, "Ptr")
    targetID := 0
    if (rootID && IsWhatsAppWindow(rootID)) {
        targetID := rootID
    } else {
        for hwnd in WinGetList() {
            if IsWhatsAppWindow(hwnd) {
                title := WinGetTitle("ahk_id " hwnd)
                if (title != "" && title != "WhatsApp") {
                    targetID := hwnd
                    break
                }
            }
        }
    }
    if (!targetID) {
        ShowToast(T("Kein Anruffenster gefunden", "No call window found"), "EF4444")
        return
    }
    ghostWin := targetID
    WinSetExStyle("+0x80020", "ahk_id " ghostWin)
    WinSetTransparent(0, "ahk_id " ghostWin)
    WinSetRegion("0-0 W0 H0", "ahk_id " ghostWin)
    ShowToast(T("Anruf unsichtbar", "Call invisible"), "25D366")
}

IsWhatsAppWindow(hwnd) {
    try {
        proc := WinGetProcessName("ahk_id " hwnd)
        title := WinGetTitle("ahk_id " hwnd)
        if (proc = "WhatsApp.exe" || proc = "WhatsApp.Root.exe")
            return true
        if (proc = "ApplicationFrameHost.exe" && InStr(title, "WhatsApp"))
            return true
    } catch {
        return false
    }
    return false
}

RestoreWindow(*) {
    global ghostWin
    if (ghostWin != 0 && WinExist("ahk_id " ghostWin)) {
        WinSetRegion(, "ahk_id " ghostWin)
        WinSetExStyle("-0x20", "ahk_id " ghostWin)
        WinSetTransparent("Off", "ahk_id " ghostWin)
    }
    ghostWin := 0
}
