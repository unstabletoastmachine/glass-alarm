# GlassAlarm

A native macOS alarm clock with a Liquid Glass look. Built with SwiftUI for macOS 26.

## Download

Get the latest build from the [Releases](../../releases/latest) page. Unzip `GlassAlarm-1.0.0.zip`, move `GlassAlarm.app` to Applications, and open it.

The app is ad-hoc signed, not notarized by Apple. On first open, right-click the app and choose **Open**. Allow notifications when macOS asks.

## Features

- **Alarms** with repeat days, one-time alarms, labels, and on/off switches.
- **Custom ringtones**: import MP3, M4A, AAC, WAV, AIFF, or CAF files. Files are copied into the app library. You can also drop files on the Ringtones page.
- **Built-in chimes**: Sunrise, Daybreak, Orbit, and Still Water. They are synthesized by the app, so no audio assets are needed.
- **Repeat ringtone**: choose if the ringtone loops until you stop the alarm, or plays one time. The alarm screen stays until you stop it.
- **Snooze** with 5, 10, 15, 20, or 30 minutes. A finished timer can snooze for 5 minutes.
- **Fade-in** volume over 20 seconds.
- **Wake-up check**: solve a quick math question to stop the alarm.
- **Countdown timer** with presets and a custom minutes/seconds wheel.
- **Preview** any ringtone before you use it.
- **Full-window ring screen** with snooze and stop buttons. Snooze and stop are also in the menu bar panel.
- **Menu bar extra** that shows the next alarm or a running timer. Closing the window keeps the app in the menu bar.
- **Notification backup**: if the app misses an alarm, a system notification with the system alert sound appears 4 seconds later. The chosen ringtone, including MP3 files, plays while the app runs.
- **Settings**: 24-hour clock and notification backup on/off.
- Two disabled sample alarms are added on first launch. They do not ring until you turn them on.

## Requirements

- macOS 26 or later.
- Swift 6 toolchain (Swift 6.3 was used to build this).

## Build and run

Build the app bundle:

```bash
bash scripts/build-app.sh
open dist/GlassAlarm.app
```

Build and run from source without a bundle:

```bash
swift run GlassAlarm
```

Note: notification backup and the Dock icon need the `.app` bundle.

## How ringtones work

- GlassAlarm plays the chosen ringtone in the app. Keep the app running so your alarm rings with your sound.
- The app hides its window when you close it. It stays in the menu bar. Use the menu bar icon to open the app, snooze, or stop a ringing alarm.
- Notification backup uses the system notification sound. macOS does not let an app play a custom MP3 in a notification.
- Custom ringtone files are copied into the app library. The original files are not changed. Deleting a custom ringtone sets any alarm or timer that used it back to the default sound.

## Install from a release

1. Download `GlassAlarm-<version>.zip` from Releases and unzip it.
2. Move `GlassAlarm.app` to your Applications folder.
3. Open the app. If macOS blocks it, right-click the app and choose **Open**.
4. Allow notifications. Keep the app running in the menu bar so alarms ring with your sound.

## Data location

```
~/Library/Application Support/GlassAlarm/data.json
~/Library/Application Support/GlassAlarm/Ringtones/
```

Alarms, settings, and ringtone metadata are stored in `data.json`. Imported ringtone files are stored in `Ringtones`.

## Project layout

```
Package.swift
Sources/GlassAlarm/
  GlassAlarmApp.swift        App entry, window and menu bar scenes
  Models.swift               Data and runtime models
  Services/
    AlarmEngine.swift        Scheduling, persistence, audio, timer, ring state
    ChimeSynthesizer.swift   In-memory WAV chimes
    NotificationService.swift Notification backup
    WindowManager.swift      Window lifecycle
  Views/
    ContentView.swift        Root layout and overlays
    SidebarView.swift        Clock, navigation, next-up card, settings
    AlarmsView.swift         Alarm list and cards
    AlarmEditorView.swift    Alarm editor
    TimerView.swift          Countdown timer
    SoundsView.swift         Ringtones and import
    RingView.swift           Full-window ring screen and wake-up check
    MenuBarView.swift        Menu bar panel
    WheelColumn.swift        Number wheel control
    Theme.swift              Shared colors and components
    BackdropView.swift       Colorful backdrop
Resources/AppIcon.icns
scripts/build-app.sh
scripts/make-icon.swift
```

See [CHANGELOG.md](CHANGELOG.md) for release history.
