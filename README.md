<p align="center"><img src="docs/images/hero.png" alt="Cooler, part of Wild OS" width="100%"></p>

# Cooler

Cooler runs an NZXT Kraken liquid cooler from the Linux desktop. It draws live faces on the cooler's round screen, and sets how fast the pump and fans run. Lighting is on the way.

It is one of [Wild OS](https://wildos.io)'s own apps. You install it from the Wild OS Store, and it only appears in Start on a PC that has a supported cooler plugged in.

- Website: [wildos.io](https://wildos.io)
- Wild OS source: [github.com/wildorigins/wildos](https://github.com/wildorigins/wildos)
- Licence: GPL-3.0-or-later

<p align="center"><img src="docs/images/faces.gif" alt="Four of the screen faces, moving" width="820"></p>

## What it does

**Screen faces.** Ten bold faces made to be read from across a desk, twelve classic ones, or a picture or GIF of your own, all drawn live with this PC's own readings: CPU and GPU temperature, liquid temperature, pump speed, CPU load and a graph of the last minute. A red warning face takes over by itself when things get too hot.

**Pump and fans.** Quiet, Balanced and Performance modes, or a curve of your own that you drag on a chart. The curves are kept by a system service, so they are back in place at start-up before anyone signs in, and they still apply with the app closed.

**Lighting, not working yet.** The Lighting page is there, but it doesn't change any lights yet. When it does, it will cover every lit part in the PC.

**Readings.** Liquid temperature, pump and fan speeds, CPU temperature with the day's highest, all updating once a second.

**Kept on your PC.** Settings are saved locally. Cooler makes no network connections, has no account and does no tracking.

## The faces

<p align="center"><img src="docs/images/faces-bold.png" alt="The ten bold faces: Tide, Dial, Pair, Trio, Plain, Pulse, Bars, Big clock, Hands and Stack" width="100%"></p>

The bold faces carry one heavy number each and plenty of black around it, so the screen reads through a side panel. Their rings take the ring colour you choose.

<p align="center"><img src="docs/images/faces.png" alt="The twelve classic faces: Liquid, Clock, Last minute, Both, Cores, Warp, Tunnel, Reactor, Hive, Matrix, Neon and RGB ring" width="100%"></p>

These pictures are rendered from the same QML that draws on the cooler.

| Face | Shows |
| --- | --- |
| Tide | The temperature over a wave that rises as it warms, with the liquid temperature |
| Dial | One thick ring filled to the temperature |
| Pair | CPU and GPU, each with its own arc down one side |
| Trio | The temperature on a ring, with the other temperature and the liquid's beside it |
| Plain | The temperature as large as it goes |
| Pulse | The temperature over a line of the last minute |
| Bars | CPU load with a bar for each core |
| Big clock | Time and date over drifting colour, the seconds round the rim |
| Hands | A watch face |
| Stack | Hours over minutes, with the temperature underneath |
| Liquid | Temperature over a liquid level, with liquid temperature and pump speed |
| Clock | Time and date, with CPU and liquid temperature |
| Last minute | A graph of the last 60 seconds, with the low and high |
| Both | CPU and GPU side by side over the last minute |
| Cores | Load on every core, and the overall load |
| Warp, Tunnel, Reactor, Hive, Matrix, Neon, RGB ring | Animated faces around the temperature, most with GPU and liquid or load underneath |

<p align="center"><img src="docs/images/app-screen.png" alt="The Screen page: the face on the cooler now, the bold, your own and classic faces to choose from, and the screen options" width="100%"></p>

Options on the Screen page:

- Brightness, and rotation in quarter turns (0°, 90°, 180°, 270°) to suit how the cooler is mounted
- Which temperature leads: CPU, GPU or both
- Ring colour for the bold faces: six ready-made blends, the Wild OS theme colour, or any two colours, turning amber to red from 80° unless you switch that off
- Your own picture or GIF (GIF, PNG, JPG or WebP up to 32 MB), filling the screen or shown whole, dimmed or not, with one temperature, both or none on top. Animated pictures loop
- Use the colours of your Wild OS theme on the classic faces
- Show or hide the small Wild OS mark
- Dim the screen after ten minutes idle, to protect the panel

<img src="docs/images/faces/limit.png" alt="The warning face" width="180" align="right">

**The warning face.** "At its limit" replaces whatever face you chose until the PC cools. It can be set off by the liquid passing a temperature you pick (50° by default) or by the CPU sitting at its limit for 10 seconds, 30 seconds (the default), 1 minute or 2 minutes.

<br clear="right">

## Cooling

<p align="center"><img src="docs/images/curves.png" alt="Fan and pump curves for the Quiet, Balanced and Performance modes" width="100%"></p>

The curves follow the liquid temperature, not the CPU, so the fans and pump do not surge every time the CPU spikes. Balanced is the default.

Fan speed, per cent, at each liquid temperature:

| Mode | 20° | 30° | 40° | 50° | 55°+ |
| --- | --- | --- | --- | --- | --- |
| Quiet | 20 | 24 | 35 | 67 | 100 |
| Balanced | 25 | 30 | 51 | 90 | 100 |
| Performance | 35 | 51 | 85 | 100 | 100 |

Pump speed, per cent, at each liquid temperature:

| Mode | 20° | 30° | 40° | 50° | 55°+ |
| --- | --- | --- | --- | --- | --- |
| Quiet | 50 | 54 | 65 | 85 | 100 |
| Balanced | 60 | 65 | 78 | 96 | 100 |
| Performance | 70 | 83 | 100 | 100 | 100 |

<p align="center"><img src="docs/images/app-cooling.png" alt="The Cooling page: readings, the three modes and the fan curve" width="100%"></p>

Extra options:

- **Your own curve.** Drag the points on the chart, with one curve for the fans and one for the pump.
- **Stop the fans when cool.** The fans stop while the liquid is below 28°.
- **Pump never below.** A floor under the whole pump curve.
- **Full speed in games.** On by default. A game is a running Steam game or anything that has asked for GameMode.

## Supported coolers

Cooler works with NZXT Kraken coolers that have a screen. Other makes are not supported yet.

| Cooler | USB id | Screen |
| --- | --- | --- |
| Kraken Z (Z53, Z63, Z73) | `1e71:3008` | Round, 320 by 320 |
| Kraken Elite (2023) | `1e71:300c` | Round, 640 by 640 |
| Kraken (2023) | `1e71:300e` | Round, 240 by 240 |
| Kraken Elite RGB (2024) | `1e71:3012` | Round, 640 by 640 |

The cooler connects over its internal USB lead to a header on the motherboard. Fans plugged into the cooler are controlled by Cooler. Fans plugged into the motherboard are left to the motherboard, and Cooler says so.

<p align="center"><img src="docs/images/app-about.png" alt="The About page: the cooler, how it is connected and what works on Wild OS" width="100%"></p>

What works and what does not:

| | |
| --- | --- |
| Screen faces | Yes, all of them and your own pictures, with live readings |
| Pump and fan speeds | Yes, modes and your own curve |
| Lighting | Not yet. The page is there but doesn't change any lights yet. |
| Temperature readings | Yes: liquid, pump and fan speeds |
| Firmware updates | No. These need the maker's own software. |

## Specifications

| | |
| --- | --- |
| Version | 0.1.10 |
| Package | `wildos-cooler` |
| App id | `org.wildos.cooler` |
| Screen frame rate | About 13 frames a second, which is as fast as the cooler accepts them |
| Readings | Once a second |
| GPU temperature | From the kernel's hwmon, or NVIDIA's NVML for NVIDIA cards |
| Languages | English and 43 translations |
| Toolkit | Qt 6.8 and QML, KDE Frameworks 6 |
| Cooler driver | [liquidctl](https://github.com/liquidctl/liquidctl), with Cooler's own frame sender for the screen |
| Lighting | Not working yet. It will go through `wildos-lighting` and OpenRGB |
| Settings | `~/.config/wildoscoolerrc`, and `/var/lib/wildos-cooler/state.json` for the curves |
| Licence | GPL-3.0-or-later |

## How it is built

Cooler is four programs.

**`wildos-coolerd`** is the only one that talks to the cooler. It is a small Python system service built on liquidctl. udev starts it when a supported cooler is plugged in, it puts the saved pump and fan curves back straight away, and it leaves again when the cooler is unplugged. Nobody else gets the USB device.

**`wildos-cooler-faces`** runs in your session and draws the chosen face. It only works while there is a cooler, your session is in front and unlocked, and faces are switched on. Otherwise it draws nothing and reads nothing. When it stops, the cooler goes back to its own liquid temperature screen, so it never freezes on a face with stale numbers.

**`wildos-cooler`** is the window: Screen, Cooling, Lighting and About.

**`wildos-cooler-face-render`** renders any face to PNG, for working on faces without a cooler.

The service is on the system bus as `io.wildos.Cooler`, at `/io/wildos/Cooler`, with the interface `io.wildos.Cooler1`:

| Method | What it does |
| --- | --- |
| `Describe` | Whether a cooler is present, its model, screen size, firmware and whether fans are plugged into it |
| `Readings` | Liquid temperature, pump and fan speed and duty |
| `LookAgain` | Search for a cooler again |
| `SetBrightness`, `SetRotation` | Screen brightness and which way up it sits |
| `SetCurve` | A pump or fan curve, as temperature and per cent points |
| `SetFullSpeed` | Everything flat out, used for games |
| `ShowLiquid` | Put the cooler back on its own screen |
| `OpenFrames` | Hands back one end of a socket for screen frames |

Frames do not go over the bus. Whoever draws the faces writes whole frames into the socket and the service sends the newest to the cooler, dropping any it has no time for.

Anything that changes the cooler is checked with polkit (`io.wildos.cooler.control`) and is only allowed for the person sitting at the PC.

## Install

On Wild OS, open the Store and install **Cooler** from the Wild OS section. It is not installed by default because most PCs do not have one of these coolers.

Cooler is built for Wild OS and leans on two of its packages, `wildos-ui` and `wildos-lighting`, which live in the [Wild OS repository](https://github.com/wildorigins/wildos/tree/main/packages). It is not packaged for other distributions.

## Build from source

You need Qt 6.8 or newer (Base, Declarative, ShaderTools, Tools), KDE Frameworks 6 (Config, CoreAddons, DBusAddons, IdleTime, WindowSystem), CMake 3.25 and extra-cmake-modules, plus `wildos-ui` and `wildos-lighting` from the Wild OS repository. At run time it needs `liquidctl`, `python3-dbus`, `python3-gi`, polkit and udev.

```sh
cmake -S . -B build
cmake --build build
```

The Debian packaging is in `debian/`, so `dpkg-buildpackage -us -uc -b` builds the `.deb` that Wild OS ships.

The faces build by themselves, with nothing from Wild OS:

```sh
cmake -S faces -B build-faces
cmake --build build-faces
./build-faces/wildos-cooler-face-render --face liquid --time 2.5 --size 640 --out liquid.png
./build-faces/wildos-cooler-face-render --face warp --frames 39 --fps 13 --size 320 --out-dir frames/
```

### Working without a cooler

Set `WILDOS_COOLER_FAKE` and the window runs against a stand-in:

```sh
WILDOS_COOLER_FAKE=kraken  wildos-cooler               # 640 screen, three fans, lighting
WILDOS_COOLER_FAKE=krakenz wildos-cooler --page cooling # Kraken Z, fans on the motherboard
WILDOS_COOLER_FAKE=none    wildos-cooler               # no cooler found
```

`--page` opens on `screen`, `cooling`, `lighting` or `about`.

### Tests

```sh
python3 service/tests/kraken_test.py
dbus-run-session -- python3 service/tests/service_test.py
```

## Layout

| Folder | What is in it |
| --- | --- |
| `app/` | The window: QML pages and the C++ behind them |
| `faces/` | The screen faces, their shaders and the PNG renderer |
| `streamer/` | `wildos-cooler-faces`, which draws the chosen face for the cooler |
| `service/` | `wildos-coolerd`, its udev rule, polkit policy, D-Bus files and tests |
| `client/` | The D-Bus client and setting names shared by the window and the streamer |
| `sensors/` | This PC's CPU and GPU readings |
| `i18n/` | Translations |
| `data/` | Icon, desktop entry and Store metadata |
| `debian/` | Packaging |

## Problems

Report problems on the [Wild OS issue list](https://github.com/wildorigins/wildos/issues). The About page in Cooler has **Save a report**, which writes the readings and settings to a text file to attach.

## Not affiliated with NZXT

Cooler is part of Wild OS and is built on open-source drivers. It is not made or endorsed by NZXT. Kraken is a trademark of NZXT.
