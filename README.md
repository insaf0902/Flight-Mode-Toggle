# Flight Mode Toggle

A KernelSU Next module that hides the flight mode icon (✈) in the status bar, with a switch in a liquid glass WebUI.

> **⚠️ Only for the Redmi Note 13 Pro+ 5G (zircon) on HyperOS.**
> The installer refuses any other phone. Tested on DeadZone GamingPlus (HyperOS 3, Android 16). It uses a HyperOS setting, so it may do nothing on other ROMs.

<p align="center"><img src="screenshots/switch.png" width="640" alt="Left: the switch is on and the flight mode icon is hidden. Right: the switch is off and the icon is showing."></p>

## Features

- **Switch on = icon hidden, switch off = icon showing.** The status bar changes straight away.
- **No reboot needed**, not even after installing.
- Your other status bar icons keep their settings.
- Doesn't modify system files, and runs nothing at startup.
- Light and dark mode.

It only hides the icon. It doesn't turn flight mode on or off.

## Install

1. Download the zip from [Releases](../../releases/latest).
2. Install it in KernelSU Next, then pull down to refresh the module list.
3. Tap the module and turn the switch on.

KernelSU Next may show a Reboot button or an "updated" label. The switch works anyway, and the label clears at your next restart.

## Remove

**Turn the switch off first**, or the icon stays hidden. Then remove the module.

Already removed it? Install it again and turn the switch off.

## How it works

HyperOS keeps a list of hidden status bar icons, which is what **Customize icon display** in Settings edits. That screen has no entry for flight mode, so the module adds or removes `airplane` in the same list.

## Build

```
cd module && zip -r ../Flight-Mode-Toggle-v1.3.zip .
```
