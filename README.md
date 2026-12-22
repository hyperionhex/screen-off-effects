# Screen Off Effects

Nine screen-off animations for rooted Android phones, as KernelSU modules. No app, no background process.

> [!WARNING]
> **Only checked on the crDroid custom ROM** (13.2, Android 17, Poco F3, KernelSU), and so far only with an earlier build of Matrix rain.
> Other ROMs may show no effect or may fail to start. These modules run during startup, so back up your data and know how to remove a module from recovery or safe mode.
> Provided as is, with no warranty. You use them at your own risk, and the author is not responsible for data loss, boot loops or damaged devices.

![Every effect, left to right from start to end](preview.png)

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

## Install

1. Back up your data. This runs during startup, so there is always some risk.
2. Install **one** zip in KernelSU. Installing another one replaces it.
3. Set the ROM's screen-off animation to **Fade**, if it has that setting.
4. Restart, and leave the phone on for at least a minute.

To remove it, delete the module and restart.

## Will it work on my phone?

It works only if the ROM draws its fade with Android's `color_fade_frag` shader.

| Phone and ROM | Result |
|---|---|
| Poco F3, crDroid 13.2 (Android 17), KernelSU | An earlier build of Matrix rain works. The other effects have only been run in the browser preview |
| Poco F1, Infinity X (Android 17) | Does **not** work: the ROM never uses this shader |
| Anything else, including Magisk | Not tested |

## Speed

Android fixes the length at 0.4 s, multiplied by *Developer options > Animator duration scale*. That setting also changes other animations.

## If the phone does not start

Hold the power button to force a restart. The module is designed to notice the unfinished start and switch itself off. If it does not, use KernelSU safe mode (press volume down repeatedly during startup).

## How it works

A small static resource overlay replaces the two `color_fade` shader files. It is mounted over `/product/overlay` before Android starts, so no system file is modified. Effects are in `src/effects`; `src/build.py` builds the zips.

## Credits

- `color_fade_vert.vert` and the shader interface are based on the Android Open Source Project (Apache 2.0).
- The `hash` function is based on "Hash without Sine" by Dave Hoskins (MIT).
- The letter shapes in Matrix rain are drawn from DejaVu Sans Mono.
