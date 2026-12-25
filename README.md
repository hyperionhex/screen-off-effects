# Screen Off Effects

Nine screen-off animations for rooted Android phones, as KernelSU modules. No app, no background process.

> [!WARNING]
> **Tested on only two phones, and most of the effects have never run on a phone.** See [What has been tested](#what-has-been-tested).
> These change how Android starts. On another phone or ROM they may do nothing, or stop the phone from starting.
> Back up first, and know how to turn modules off without the screen. Provided as is, with no warranty. You use it at your own risk, and the author is not responsible for data loss, boot loops or damaged devices.

![Every screen-off effect, left to right from start to end](preview.png)

| Module | Effect |
|---|---|
| `1-black-hole.zip` | The screen swirls into a black hole with a burning ring |
| `2-ember-burn.zip` | Burns away like paper, with glowing edges |
| `3-glass-shatter.zip` | Cracks like glass and the pieces fall |
| `4-neon-portal.zip` | A neon ring closes in and bends the screen |
| `5-glitch.zip` | Torn slices, split colours, blocks dropping out |
| `6-stardust.zip` | Turns to glowing dust and drifts away |
| `7-matrix-rain.zip` | Green letters rain down and eat the screen |
| `8-ascii-terminal.zip` | Becomes terminal text, then is deleted line by line |
| `9-sudo-poweroff.zip` | Folds into a terminal that types `> sudo poweroff` |

Open `preview.html` in a browser to see them move.

## What has been tested

| | Poco F3, crDroid 13.2, Android 17, KernelSU | Poco F1, Infinity X, Android 17, ReSukiSU |
|---|---|---|
| **Matrix rain** | **Works**, using an earlier build of this module. The zip here is a newer build and has not been run on a phone | **Does not work.** This ROM never uses the shader that is replaced |
| **The other 8 effects** | Not tested on a phone, only in the browser preview | Do not work, for the same reason |

**Not tested at all:** Magisk, APatch, other ROMs, stock ROMs (MIUI, HyperOS, One UI, Pixel), other Android versions, tablets, foldables, and long-term use. Testing so far covers a short period on one phone of each model.

## Risks

- **The phone may not start.** Have a backup and a working recovery.
- **ROM updates can break them.** Turn them off before updating, and try them again afterwards.
- **Root itself has risks:** weaker security, possible loss of warranty, and apps that refuse to run.
- **Flashing:** some effects flash or change quickly. Avoid them if you are sensitive to flashing lights.
- They mount over `/product/overlay` during startup, so they may conflict with other modules that change that folder.
- **Do not hide or unmount `/product/overlay` for apps** (for example with a KernelSU umount list). It made Chrome, Brave and in-app web pages stop loading on our Poco F3, until it was undone.
- They are designed to switch themselves off after a start that did not finish. **This has never been tested with a real failure.**

**Battery:** expected to be small, because nothing runs between animations. This is an estimate and has not been measured.

## Install

1. Back up your data.
2. Install **one** zip in KernelSU. Installing another one replaces it.
3. Set the ROM's screen-off animation to **Fade**, if it has that setting.
4. Restart, and leave the phone on for at least a minute.

## If something goes wrong

- **The phone does not start:** hold the power button to force a restart, then press volume down repeatedly while it starts. KernelSU's safe mode should turn all modules off.
- **To remove an effect:** delete the module in KernelSU and restart.

## Speed

Android's 0.4 s multiplied by *Developer options > Animator duration scale*. That setting also changes other animations.

## How it works

A small static resource overlay replaces Android's two `color_fade` shader files. It is mounted over `/product/overlay` before Android starts, so no system file is modified. The effects are in `src/effects`, and `src/build.py` builds the zips.

## Credits

- `color_fade_vert.vert` and the shader interface are based on the Android Open Source Project (Apache 2.0).
- The `hash` function is based on "Hash without Sine" by Dave Hoskins (MIT).
- The letter shapes in Matrix rain are drawn from DejaVu Sans Mono.
