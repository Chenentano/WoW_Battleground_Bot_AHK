#NoEnv

mainInterval := 7000  ; 2 Sekunden
sitInterval  := 15000  ; 5 Sekunden
randomMin := 10000
randomMax := 30000
useRandom := 0
running := 0
clickerRunning := 0
clickInterval := 500
repeatWaitTime := 1200000  ; 20 Minuten (in ms)
intervalClickerRunning := 0
intervalClickX := 0
intervalClickY := 0
intervalClickTime := 15000  ; 15 Sekunden
coordinates := []
coordinateIndex := 1
configFile := A_ScriptDir . "\config.ini"

; Bildschirmaufloesung ermitteln
SysGet, screenWidth, 78
SysGet, screenHeight, 79

; ===== MODERNE GUI MIT TABS =====
Gui, +Resize
Gui, Color, F0F0F0
Gui, Font, s11 Bold cFFFFFF, Segoe UI
Gui, Add, Progress, x0 y0 w500 h60 Background0088CC cBlue
Gui, Add, Text, x10 y15 w480 h30 BackgroundTrans c000000, Basti ist wieder faul.
Gui, Font, s9 Norm c000000

; Tab Control erstellen
Gui, Add, Tab3, x10 y70 w480 h680, AFK|Auto-Clicker|Auto Accept|Einstellungen

; ===== TAB 1: WoW Bot =====
Gui, Tab, 1

Gui, Add, GroupBox, x20 y100 w460 h180, Timer Einstellungen
Gui, Add, Text, x35 y125 w180, Main Loop Intervall (ms):
Gui, Add, Edit, x220 y122 w120 h25 vMainIntervalInput Number, %mainInterval%
Gui, Add, Text, x345 y125 w100 Right, (empf: 7000)

Gui, Add, Text, x35 y160 w180, Sit Command Intervall (ms):
Gui, Add, Edit, x220 y157 w120 h25 vSitIntervalInput Number, %sitInterval%
Gui, Add, Text, x345 y160 w100 Right, (empf: 15000)

Gui, Add, Button, x35 y200 w400 h30 gUpdateIntervals, >> Timer-Einstellungen uebernehmen

Gui, Add, GroupBox, x20 y290 w460 h130, Random-Modus (Anti-Detection)
Gui, Add, CheckBox, x35 y315 w420 vUseRandomCB, Zufaellige Intervalle aktivieren
Gui, Add, Text, x35 y345 w150, Min. Intervall (ms):
Gui, Add, Edit, x190 y342 w100 h25 vRandomMin Number, %randomMin%
Gui, Add, Text, x300 y345 w150, Max. Intervall (ms):
Gui, Add, Edit, x310 y342 w100 h25 vRandomMax Number, %randomMax%

Gui, Add, GroupBox, x20 y430 w460 h80, Anti-AFK Status & Steuerung
Gui, Add, Text, x35 y455 w420 h40 vStatusText cRed Center, [GESTOPPT]
Gui, Font, s8
Gui, Add, Text, x35 y500 w420 h20 Center c666666, Druecke F1 zum Starten/Stoppen
Gui, Font, s9

; ===== TAB 2: Auto-Clicker =====
Gui, Tab, 2

Gui, Add, GroupBox, x20 y100 w460 h180, Koordinaten Pick-Tool
Gui, Add, Text, x35 y125 w420 h30 c666666, Tipp: Nutze das Pick-Tool oder gib Koordinaten manuell ein

Gui, Add, Text, x35 y160 w60, X-Pos:
Gui, Add, Edit, x100 y157 w80 h25 vClickX Number
Gui, Add, Text, x190 y160 w60, Y-Pos:
Gui, Add, Edit, x255 y157 w80 h25 vClickY Number
Gui, Add, Button, x345 y157 w125 h25 gPickCoordinate, > Pick (F3)

Gui, Add, Text, x35 y190 w420 h20 vMousePosDisplay c0088CC, Aktuelle Mausposition: -,-
Gui, Add, Text, x35 y210 w420 h20 vScreenResDisplay c666666, Bildschirmaufloesung: Wird geladen...

Gui, Add, Button, x35 y240 w200 h35 gAddCoordinate, + Koordinate hinzufuegen
Gui, Add, Button, x245 y240 w225 h35 gTestClick, [?] Test-Click anzeigen

Gui, Add, GroupBox, x20 y290 w460 h130, Koordinaten-Liste
Gui, Add, ListBox, x35 y315 w420 h70 vCoordinateList
Gui, Add, Button, x35 y392 w200 h25 gRemoveCoordinate, - Ausgewaehlte loeschen
Gui, Add, Button, x245 y392 w210 h25 gClearCoordinates, [X] Alle loeschen

Gui, Add, GroupBox, x20 y430 w460 h80, Clicker Einstellungen
Gui, Add, Text, x35 y455 w150, Click-Intervall (ms):
Gui, Add, Edit, x190 y452 w120 h25 vClickIntervalInput Number, %clickInterval%
Gui, Add, Text, x315 y455 w100 Right, (empf: 3000)

Gui, Add, Text, x35 y485 w150, Wartezeit nach Zyklus (sec):
Gui, Add, Edit, x190 y482 w120 h25 vRepeatWaitInput Number, 1200
Gui, Add, Text, x315 y485 w100 Right, (empf: 1200)

Gui, Add, Button, x35 y520 w420 h40 gStartClicker, >> Auto-Clicker starten (F2)
Gui, Add, Text, x35 y570 w420 h30 vClickerStatus c000000 Center, Clicker: Inaktiv

; ===== TAB 3: Auto Accept =====
Gui, Tab, 3

Gui, Add, GroupBox, x20 y100 w460 h180, Auto Accept Koordinate
Gui, Add, Text, x35 y125 w420 h30 c666666, Klickt automatisch eine Koordinate in festem Intervall (z.B. fuer Accept-Buttons)

Gui, Add, Text, x35 y165 w60, X-Pos:
Gui, Add, Edit, x100 y162 w80 h25 vIntervalClickX Number, %intervalClickX%
Gui, Add, Text, x190 y165 w60, Y-Pos:
Gui, Add, Edit, x255 y162 w80 h25 vIntervalClickY Number, %intervalClickY%
Gui, Add, Button, x345 y162 w125 h25 gPickAcceptCoordinate, > Pick (F3)

Gui, Add, Text, x35 y200 w150, Intervall (Sekunden):
Gui, Add, Edit, x190 y197 w120 h25 vIntervalClickTime Number, 15
Gui, Add, Text, x315 y200 w100 Right, (empf: 15)

Gui, Add, Button, x35 y240 w420 h40 gStartIntervalClicker, >> Auto Accept starten (F4)
Gui, Add, Text, x35 y290 w420 h30 vIntervalClickerStatus c000000 Center, Auto Accept: Inaktiv

; ===== TAB 4: Einstellungen =====
Gui, Tab, 4

Gui, Add, GroupBox, x20 y100 w460 h150, Konfiguration verwalten
Gui, Add, Text, x35 y125 w420 h40 c666666, Speichere deine Einstellungen um sie beim naechsten Start automatisch zu laden.

Gui, Add, Button, x35 y175 w420 h35 gSaveConfig, >> Konfiguration speichern
Gui, Add, Button, x35 y220 w420 h35 gLoadConfig, << Konfiguration laden

Gui, Add, GroupBox, x20 y270 w460 h180, Tastenkombinationen
Gui, Font, s9 Bold
Gui, Add, Text, x35 y295 w420, Hotkeys:
Gui, Font, s9 Norm
Gui, Add, Text, x35 y320 w420, F1 - Anti-AFK starten/stoppen
Gui, Add, Text, x35 y345 w420, F2 - Auto-Clicker starten/stoppen
Gui, Add, Text, x35 y370 w420, F3 - Aktuelle Mausposition uebernehmen
Gui, Add, Text, x35 y395 w420, F4 - Auto Accept starten/stoppen
Gui, Add, Text, x35 y420 w420, ESC - Programm beenden (bei Bedarf)

Gui, Add, GroupBox, x20 y470 w460 h80, Info
Gui, Add, Text, x35 y495 w420 h40 Center c666666, BastiBG`nVersion 1.0 - 2026

Gui, Tab

; Mausposition-Update starten
SetTimer, UpdateMousePos, 50

; Config beim Start laden (nach GUI-Definition!)
if FileExist(configFile)
    Gosub, LoadConfigSilent

; Fenster anzeigen
Gui, Show, w500 h770, BastiBG
return

TestClick:
    Gui, Submit, NoHide
    if (ClickX = "" || ClickY = "") {
        MsgBox, Bitte erst X und Y Koordinaten eingeben!
        return
    }
    
    ; Visueller Indicator - kleine Markierung zeigen
    x := ClickX
    y := ClickY
    
    ; Zeichne ein kleines Fenster als Indikator
    Gui, 2: Color, FF0000
    Gui, 2: -Caption +AlwaysOnTop +ToolWindow
    Gui, 2: Show, x%x% y%y% w20 h20
    
    ; Sound als Bestätigung
    SoundBeep, 1000, 100
    
    ; Nach 1 Sekunde wieder schließen
    SetTimer, CloseTestWindow, 1000
return

CloseTestWindow:
    SetTimer, CloseTestWindow, Off
    Gui, 2: Destroy
return

AddCoordinate:
    Gui, Submit, NoHide
    if (ClickX = "" || ClickY = "") {
        MsgBox, Bitte X und Y Koordinaten eingeben!
        return
    }
    newCoord := ClickX . "," . ClickY
    coordinates.Push(newCoord)
    GuiControl,, CoordinateList, %newCoord%
    GuiControl, , ClickX
    GuiControl, , ClickY
return

RemoveCoordinate:
    Gui, Submit, NoHide
    GuiControlGet, selection, , CoordinateList
    
    ; Finde den Index der ausgewählten Koordinate
    if (selection != "") {
        Loop, % coordinates.Length()
        {
            if (coordinates[A_Index] = selection) {
                coordinates.RemoveAt(A_Index)
                break
            }
        }
        
        ; ListBox aktualisieren
        GuiControl, , CoordinateList, |  ; Clear
        for index, coord in coordinates
            GuiControl, , CoordinateList, %coord%
    } else {
        ToolTip, Bitte erst eine Koordinate auswaehlen!
        SetTimer, RemoveToolTip, 2000
    }
return

ClearCoordinates:
    coordinates := []
    GuiControl, , CoordinateList, |
    ToolTip, Alle Koordinaten geloescht!
    SetTimer, RemoveToolTip, 2000
return

SaveConfig:
    Gui, Submit, NoHide
    
    ; Timer Einstellungen speichern
    IniWrite, %MainIntervalInput%, %configFile%, Settings, mainInterval
    IniWrite, %SitIntervalInput%, %configFile%, Settings, sitInterval
    IniWrite, %RandomMin%, %configFile%, Settings, randomMin
    IniWrite, %RandomMax%, %configFile%, Settings, randomMax
    IniWrite, %UseRandomCB%, %configFile%, Settings, useRandom
    IniWrite, %ClickIntervalInput%, %configFile%, Settings, clickInterval
    IniWrite, %RepeatWaitInput%, %configFile%, Settings, repeatWaitTime
    
    ; Koordinaten speichern
    IniWrite, % coordinates.Length(), %configFile%, Coordinates, count
    Loop, % coordinates.Length()
    {
        coord := coordinates[A_Index]
        IniWrite, %coord%, %configFile%, Coordinates, coord%A_Index%
    }
    
    ToolTip, Config erfolgreich gespeichert!
    SetTimer, RemoveToolTip, 2000
return

LoadConfig:
    Gosub, LoadConfigSilent
    ToolTip, Config erfolgreich geladen!
    SetTimer, RemoveToolTip, 2000
return

LoadConfigSilent:
    if !FileExist(configFile)
        return
    
    ; Timer Einstellungen laden
    IniRead, mainInterval, %configFile%, Settings, mainInterval, 7000
    IniRead, sitInterval, %configFile%, Settings, sitInterval, 15000
    IniRead, randomMin, %configFile%, Settings, randomMin, 10000
    IniRead, randomMax, %configFile%, Settings, randomMax, 30000
    IniRead, useRandom, %configFile%, Settings, useRandom, 0
    IniRead, clickInterval, %configFile%, Settings, clickInterval, 3000
    IniRead, repeatWaitSec, %configFile%, Settings, repeatWaitTime, 600
    repeatWaitTime := repeatWaitSec * 1000  ; In Millisekunden umrechnen
    
    ; GUI aktualisieren
    GuiControl,, MainIntervalInput, %mainInterval%
    GuiControl,, SitIntervalInput, %sitInterval%
    GuiControl,, RandomMin, %randomMin%
    GuiControl,, RandomMax, %randomMax%
    GuiControl,, UseRandomCB, %useRandom%
    GuiControl,, ClickIntervalInput, %clickInterval%
    GuiControl,, RepeatWaitInput, %repeatWaitSec%
    
    ; Koordinaten laden
    IniRead, coordCount, %configFile%, Coordinates, count, 0
    coordinates := []
    GuiControl, , CoordinateList
    
    Loop, %coordCount%
    {
        IniRead, coord, %configFile%, Coordinates, coord%A_Index%, ERROR
        if (coord != "ERROR") {
            coordinates.Push(coord)
            GuiControl,, CoordinateList, %coord%
        }
    }
return

StartClicker:
    Gui, Submit, NoHide
    if (coordinates.Length() = 0) {
        MsgBox, Bitte erst Koordinaten hinzufuegen!
        return
    }
    clickInterval := ClickIntervalInput
    clickerRunning := !clickerRunning
    if (clickerRunning) {
        GuiControl,, ClickerStatus, % "Clicker: AKTIV (F2 = Stoppen)"
        GuiControl, +c00FF00, ClickerStatus
        SetTimer, AutoClicker, %clickInterval%
        coordinateIndex := 1
    } else {
        GuiControl,, ClickerStatus, % "Clicker: Inaktiv (F2 = Starten)"
        GuiControl, +c000000, ClickerStatus
        SetTimer, AutoClicker, Off
    }
return

UpdateIntervals:
    Gui, Submit, NoHide
    mainInterval := MainIntervalInput
    sitInterval := SitIntervalInput
    randomMin := RandomMin
    randomMax := RandomMax
    useRandom := UseRandomCB
    

    if (running) {
        SetTimer, MainLoop, Off
        SetTimer, SitCommand, Off
        SetTimer, MainLoop, %mainInterval%, On
        SetTimer, SitCommand, %sitInterval%, On
    }
    
    ToolTip, Einstellungen uebernommen!
    SetTimer, RemoveToolTip, 2000
return

GuiClose:
    ExitApp

UpdateMousePos:
    MouseGetPos, mouseX, mouseY
    GuiControl,, MousePosDisplay, % "Aktuelle Mausposition: " . mouseX . "," . mouseY
return

RemoveToolTip:
    SetTimer, RemoveToolTip, Off
    ToolTip
return

PickCoordinate:
    MsgBox, 0, Koordinate picken, Bewege die Maus zur gewünschten Position und drücke F3`n(Oder klicke OK und F3 wird ab sofort die Position übernehmen)
    pickingActive := true
return

PickAcceptCoordinate:
    MsgBox, 0, Auto Accept Koordinate picken, Bewege die Maus zur gewünschten Position und drücke F3`n(Oder klicke OK und F3 wird ab sofort die Position übernehmen)
    pickingAcceptActive := true
return

F3::
    if (pickingActive) {
        MouseGetPos, newX, newY
        GuiControl,, ClickX, %newX%
        GuiControl,, ClickY, %newY%
        pickingActive := false
        ToolTip, Position uebernommen: %newX%`, %newY%
        SetTimer, RemoveToolTip, 2000
    } else if (pickingAcceptActive) {
        MouseGetPos, newX, newY
        GuiControl,, IntervalClickX, %newX%
        GuiControl,, IntervalClickY, %newY%
        pickingAcceptActive := false
        ToolTip, Auto Accept Position uebernommen: %newX%`, %newY%
        SetTimer, RemoveToolTip, 2000
    }
return

F1::
    Toggle := !Toggle
    running := Toggle
    if (Toggle) {
        GuiControl,, StatusText, % ">> LAEUFT"
        GuiControl, +c00AA00, StatusText
        SetTimer, MainLoop, %mainInterval%, On
        SetTimer, SitCommand, %sitInterval%, On
    } else {
        GuiControl,, StatusText, % "[GESTOPPT]"
        GuiControl, +cRed, StatusText
        SetTimer, MainLoop, Off
        SetTimer, SitCommand, Off
    }
return

F2::
    Gui, Submit, NoHide
    if (coordinates.Length() = 0) {
        return
    }
    clickInterval := ClickIntervalInput
    repeatWaitTime := RepeatWaitInput * 1000  ; Sekunden zu Millisekunden
    clickerRunning := !clickerRunning
    if (clickerRunning) {
        GuiControl,, ClickerStatus, % ">> CLICKER AKTIV (F2 = Stoppen)"
        GuiControl, +c00AA00, ClickerStatus
        SetTimer, AutoClicker, %clickInterval%
        coordinateIndex := 1
    } else {
        GuiControl,, ClickerStatus, % "Clicker: Inaktiv"
        GuiControl, +c000000, ClickerStatus
        SetTimer, AutoClicker, Off
    }
return

StartIntervalClicker:
    Gui, Submit, NoHide
    if (IntervalClickX = "" || IntervalClickY = "" || IntervalClickX = 0 || IntervalClickY = 0) {
        MsgBox, Bitte erst X und Y Koordinaten fuer Interval-Clicker eingeben!
        return
    }
    intervalClickX := IntervalClickX
    intervalClickY := IntervalClickY
    intervalClickTime := IntervalClickTime * 1000  ; Sekunden zu Millisekunden
    intervalClickerRunning := !intervalClickerRunning
    if (intervalClickerRunning) {
        GuiControl,, IntervalClickerStatus, % ">> INTERVAL-CLICKER AKTIV (F4 = Stoppen)"
        GuiControl, +c00AA00, IntervalClickerStatus
        SetTimer, IntervalClicker, %intervalClickTime%
    } else {
        GuiControl,, IntervalClickerStatus, % "Interval-Clicker: Inaktiv"
        GuiControl, +c000000, IntervalClickerStatus
        SetTimer, IntervalClicker, Off
    }
return

F4::
    Gui, Submit, NoHide
    if (IntervalClickX = "" || IntervalClickY = "" || IntervalClickX = 0 || IntervalClickY = 0) {
        return
    }
    intervalClickX := IntervalClickX
    intervalClickY := IntervalClickY
    intervalClickTime := IntervalClickTime * 1000  ; Sekunden zu Millisekunden
    intervalClickerRunning := !intervalClickerRunning
    if (intervalClickerRunning) {
        GuiControl,, IntervalClickerStatus, % ">> INTERVAL-CLICKER AKTIV (F4 = Stoppen)"
        GuiControl, +c00AA00, IntervalClickerStatus
        SetTimer, IntervalClicker, %intervalClickTime%
    } else {
        GuiControl,, IntervalClickerStatus, % "Interval-Clicker: Inaktiv"
        GuiControl, +c000000, IntervalClickerStatus
        SetTimer, IntervalClicker, Off
    }
return

IntervalClicker:
    if !WinExist("ahk_exe WowClassic.EXE")
        return
    
    WinGetPos, wowX, wowY, wowW, wowH, ahk_exe WowClassic.EXE
    absX := wowX + intervalClickX
    absY := wowY + intervalClickY
    
    Click, %absX%,%absY%
return

AutoClicker:
    if (coordinates.Length() = 0)
        return
    
    ; Nur klicken wenn WoWClassic.exe existiert
    if !WinExist("ahk_exe WowClassic.EXE")
        return
    
    ; WoW Fenster Position ermitteln
    WinGetPos, wowX, wowY, wowW, wowH, ahk_exe WowClassic.EXE
    
    coord := coordinates[coordinateIndex]
    parts := StrSplit(coord, ",")
    relX := parts[1]  ; Relative Koordinate zum Fenster
    relY := parts[2]
    
    ; Absolute Koordinate berechnen (Fensterposition + relative Koordinate)
    absX := wowX + relX
    absY := wowY + relY
    
    ; Erster Klick ist Rechtsklick, alle anderen Linksklick
    if (coordinateIndex = 1)
        Click, Right, %absX%,%absY%
    else
        Click, %absX%,%absY%
    
    coordinateIndex++
    if (coordinateIndex > coordinates.Length()) {
        ; Alle Koordinaten abgearbeitet - Wartezeit einstellen bevor von vorne anfangen
        coordinateIndex := 1
        Random, randomClickDelay, % repeatWaitTime - 10000, % repeatWaitTime + 10000
        GuiControl,, ClickerStatus, % "Warte " . Round(randomClickDelay/1000) . "s bis Zyklus wiederholt..."
        GuiControl, +cFFA500, ClickerStatus
        SetTimer, AutoClicker, %randomClickDelay%
        return
    }
    
    Random, randomClickDelay, % clickInterval - 100, % clickInterval + 100
    SetTimer, AutoClicker, %randomClickDelay%
return

MainLoop:
    if !WinExist("ahk_exe WowClassic.EXE")
        return
    
    if (useRandom) {
        Random, nextInterval, %randomMin%, %randomMax%
        SetTimer, MainLoop, %nextInterval%
    }
    
    ControlSend,,{Space Down}, ahk_exe WowClassic.exe
    ControlSend,,{Space Up}, ahk_exe WowClassic.exe
    ControlClick,, ahk_exe WowClassic.exe,, Left,, NA
return

SitCommand:
    if !WinExist("ahk_exe WowClassic.EXE")
        return
    ControlSend,,{Space Down}, ahk_exe WowClassic.exe
    ControlSend,,{Space Up}, ahk_exe WowClassic.exe
return
