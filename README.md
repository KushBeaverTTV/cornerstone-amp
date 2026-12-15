# Cornerstone Amp

![Cornerstone Amp](assets/banner.png)

Per-app and all-apps volume control for macOS, in the Cornerstone black, yellow and white look.

Cornerstone Amp is a modified version of [FineTune](https://github.com/ronitsingh10/FineTune) by Ronit Singh. The audio engine, the per-app controls, routing, EQ and AutoEQ are FineTune's work. This fork is shared under the [GPL-3.0](LICENSE). See [NOTICE.md](NOTICE.md) for the copyright lines and the list of changes.

> **Modified version.** Changed by Kush Beaver Productionz from 5 December 2026 onward. The changes are the Cornerstone look, the All Apps boost, the app identity and the update settings. Details below.

## What this fork changes

Compared with FineTune 1.9.0, the base of this fork:

- **Cornerstone Look.** Black panels, yellow accents and white text. Turn it off in Settings → General to follow macOS light, dark and accent colours.
- **All Apps boost.** One slider at the top of the popup raises the volume of every app. It goes up to 300% by default. Clicking the lock and confirming a speaker warning allows up to 360%. The limit resets each time the app starts.
- **Each app's own boost still works.** The 1x–4x boost on an app still works, but an app's total boost never goes above the current limit.
- **Own identity.** Its own name and icon, the app ID `com.cornerstone.amp`, the settings folder `~/Library/Application Support/CornerstoneAmp` and the URL scheme `cornerstone-amp://`. It can sit next to FineTune.
- **No update feed.** The Sparkle updater is not started, and this build has no update feed. The app will not replace itself with FineTune. You get new versions by downloading them from this repository.

Everything else is FineTune 1.9.0 as it was: per-app volume, routing, EQ, AutoEQ, device priority and the keyboard shortcuts.

## Install

**From a release.** Download `CornerstoneAmp.dmg` from the [releases page](https://github.com/KushBeaverTTV/cornerstone-amp/releases) and drag the app into Applications. The app is not signed with an Apple Developer ID. Run this once in Terminal before you open it:

```bash
xattr -dr com.apple.quarantine "/Applications/Cornerstone Amp.app"
```

**From source.** You need Xcode and macOS 15.4 or later.

```bash
git clone https://github.com/KushBeaverTTV/cornerstone-amp.git
cd cornerstone-amp
open FineTune.xcodeproj
```

Select the **FineTune** scheme and run it. The app is called Cornerstone Amp. If Xcode asks for a signing team, select one. The project does not set a team.

## First run

1. Open Cornerstone Amp. It lives in the menu bar.
2. When macOS asks, allow **Screen & System Audio Recording**. The app needs it to control the volume of other apps.
3. Click the menu bar icon. Apps that are playing sound appear by themselves.

## Configure

Open **Settings** from the popup.

- **General:** launch at login, Cornerstone Look, theme (used when Cornerstone Look is off) and popup size.
- **Shortcuts:** global volume keys, popup toggle and volume step size, as in FineTune.

Automation through the URL scheme is described in [guide/url-schemes.md](guide/url-schemes.md).

## Troubleshooting

- **The app does not show up or cannot see audio.** Check that Screen & System Audio Recording is allowed for Cornerstone Amp in System Settings → Privacy & Security.
- **Apps are missing from the list.** Apps appear once they play sound. Pinned apps stay in the list.
- **Other problems.** [guide/troubleshooting.md](guide/troubleshooting.md) is FineTune's original guide. The steps are the same. Use `cornerstone-amp://` where it says `finetune://`.

## What is not finished

- The fork has no update check. Watch this repository for new releases.
- The Updates settings code from FineTune is still in the source, but it is not shown in Settings. It is not used. Whether to remove it is open.
- The app has not been built or run on a Mac in this fork's current state. See the pull request for what was and was not checked.
- The `guide/` pages are FineTune's original documentation. Their names and screenshots still say FineTune in places.

## Where this came from and why

FineTune by [Ronit Singh](https://github.com/ronitsingh10) is the base of this fork, under the same GPL-3.0 licence. FineTune's author accepts donations through the links in its own project. The About tab in this app has a button labelled "Donate to FineTune" that goes to that page. It is FineTune's, not this fork's.

This fork changes the look, the boost limits and the identity. The audio engine is kept as FineTune built it.

## Licence

Cornerstone Amp is licensed under the [GNU General Public License v3.0](LICENSE). The copyright lines are in [NOTICE.md](NOTICE.md).
