# Notices

## Copyright

Copyright (C) 2026 Ronit Singh. FineTune, the original work this fork is based on.
Project: https://github.com/ronitsingh10/FineTune (GPL-3.0). The licence text is in [LICENSE](LICENSE).

Modifications copyright (C) 2026 Kush Beaver Productionz. Cornerstone Amp.

## Modified version

This is a modified version of FineTune 1.9.0. It is not the original program.
The modifications were made by Kush Beaver Productionz, starting on 5 December 2026. Each change is a separate commit on the `cornerstone` branch; see the git history for the dates and details.

The changes are:

- The Cornerstone look (colours, panels, corners) and its switch in Settings → General.
- The All Apps boost slider, with limits of 300% and 360% (after a warning), and a per-app boost that stays within the limit.
- The app's own name, icon, bundle ID (`com.cornerstone.amp`), settings folder and URL scheme (`cornerstone-amp://`).
- No started updater and no update feed.
- Removal of the upstream appcast, the upstream release workflow, the Chinese README and the notarised DMG script.
- Documentation changes in the README, CONTRIBUTING and `guide/`.

## Third-party components

| Component | Licence | Where it is used |
|---|---|---|
| Sparkle | MIT, with bundled components under MIT and BSD-2-Clause. Full text in Sparkle's own LICENSE file. | Linked, updater not started |
| KeyboardShortcuts (sindresorhus) | MIT | Global shortcuts |
| FluidMenuBarExtra (wadetregaskis) | MIT | Menu bar |
| swift-snapshot-testing (pointfreeco) | MIT | Tests only |

The files in `assets/` other than `assets/banner.png` are unchanged from FineTune and carry its GPL-3.0 licence. `assets/banner.png` was made for this fork.
