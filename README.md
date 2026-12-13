# 👻 WhatsApp Call Hider (WhatsApp Ghost)

![Platform](https://img.shields.io/badge/Platform-Windows_10%20%2F%2011-0078D6?logo=windows&logoColor=white)( `Windows 10 / 11`)
![Built with](https://img.shields.io/badge/Built_with-AutoHotkey_v2-334455)(https://autohotkey.com)
![Languages](https://img.shields.io/badge/Languages-English%20%2F%20Deutsch-2EA44F)(#-english)

[🇬🇧 English](#-english) | [🇩🇪 Deutsch](#-deutsch)

---

## 🇬🇧 English

**WhatsApp Call Hider (WhatsApp Ghost)** is a lightweight, standalone Windows utility built with **AutoHotkey v2** that makes the floating WhatsApp Desktop call window completely **invisible and click-through** with a single keystroke.

Whether you are **gaming, streaming, screen-sharing, or working on a single monitor**, you can keep your voice or video call active in the background without the floating call window blocking your view or catching accidental mouse clicks.

### ✨ Key Features
* **True Ghost Mode (Invisible & Click-Through):** Combines Windows extended styles (`WS_EX_LAYERED` & `WS_EX_TRANSPARENT`) with `0x0` region cropping so the call window disappears completely and passes all mouse clicks directly to the game or app underneath.
* **Custom Frameless Dark-Mode UI:** Sleek anthracite interface (`#18181B`) with WhatsApp-green accents (`#25D366`) that can be dragged from any empty area and minimized cleanly to the taskbar.
* **Built-in Keybind Recorder:** Click the keybind box and press any key or shortcut—including an instant, auto-saving toggle for the `Windows` key.
* **Instant Bilingual Toggle (🇬🇧 / 🇩🇪):** Switch between English and German on the fly using the custom-drawn flag button in the header.
* **Minimal Dark Toasts:** Unobtrusive, click-through status popups in the bottom-right corner that can be toggled on or off anytime.
* **100% Portable & Clean:** Stores all settings directly in the Windows Registry (`HKEY_CURRENT_USER\Software\WhatsAppGhost`) without creating `.ini` or config files in your folder.
* **Auto-Restore Failsafe:** Closing the app automatically restores any hidden WhatsApp call window so it never gets stuck invisible.

### 🚀 Installation & Usage
1. Go to the **[Releases](../../releases)** page (or download **`WhatsAppCallGhost - Multi-Language.exe`** directly from this repository).
2. Run the `.exe` — no installation required.
3. Click the green keybind box, press your desired shortcut (default: `F8`), and click **Save keybind**.
4. During an active WhatsApp call, press your hotkey to make the call window invisible and click-through. Press it again to bring the window back.

> **💡 Tip on Windows SmartScreen:** Because the executable is compiled from an AutoHotkey v2 script without a paid code-signing certificate, Windows SmartScreen may show a prompt on first launch. Click **More info** → **Run anyway**, or run **`WhatsAppCallGhost - Multi-Language.ahk`** directly with [AutoHotkey v2](https://autohotkey.com).

---

## 🇩🇪 Deutsch

**WhatsApp Call Hider (WhatsApp Ghost)** ist ein leichtgewichtiges, eigenständiges Windows-Tool auf Basis von **AutoHotkey v2**, mit dem sich das schwebende WhatsApp-Anruffenster per Tastenkombination komplett **unsichtbar und durchklickbar** schalten lässt.

Ideal beim **Zocken, Streamen, Bildschirmteilen oder Arbeiten auf einem Monitor**: Dein Sprach- oder Videoanruf läuft ungestört im Hintergrund weiter, ohne dass das Anruffenster deine Sicht blockiert oder versehentliche Mausklicks abfängt.

### ✨ Funktionen im Überblick
* **Echter Geist-Modus (Unsichtbar & Durchklickbar):** Kombiniert erweiterte Windows-Fensterstile (`WS_EX_LAYERED` & `WS_EX_TRANSPARENT`) mit Fenster-Zuschnitt, sodass das Anruffenster optisch verschwindet und alle Mausklicks direkt an das Spiel oder Programm dahinter durchgehen.
* **Modernes, rahmenloses Dark-Mode UI:** Schlichtes Anthrazit-Design (`#18181B`) mit WhatsApp-Grün (`#25D366`), frei an jeder freien Fläche verschiebbar und sauber in die Taskleiste minimierbar.
* **Integrierter Keybind-Recorder:** Einfach auf das Keybind-Feld klicken und eine beliebige Taste oder Kombination drücken – inklusive direktem Schalter für die `Windows`-Taste.
* **Sofortige Sprachumschaltung (🇩🇪 / 🇬🇧):** Wechsel jederzeit zwischen Deutsch und Englisch über den Flaggen-Button oben rechts im Fenster.
* **Minimale Dark-Toasts:** Dezente, klickdurchlässige Status-Hinweise unten rechts über der Taskleiste (jederzeit im UI deaktivierbar).
* **100 % Portabel:** Speichert alle Einstellungen sauber in der Windows-Registry (`HKEY_CURRENT_USER\Software\WhatsAppGhost`), ohne extra `.ini`-Dateien im Ordner anzulegen.
* **Automatische Wiederherstellung:** Beim Beenden des Tools wird ein verstecktes WhatsApp-Fenster automatisch wieder eingeblendet.

### 🚀 Installation & Nutzung
1. Lade dir unter **[Releases](../../releases)** die **`WhatsAppCallGhost - Multi-Language.exe`** herunter (oder direkt oben aus dem Repository).
2. Starte die `.exe` — es ist keine Installation notwendig.
3. Klicke auf das grüne Keybind-Feld, drücke dein gewünschtes Tastenkürzel (Standard: `F8`) und klicke auf **Keybind speichern**.
4. Drücke während eines aktiven WhatsApp-Anrufs deinen Keybind, um das Fenster unsichtbar und durchklickbar zu machen. Ein erneuter Druck holt es wieder zurück.
