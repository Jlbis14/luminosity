# Luminosus (Eos Edition) - Unofficial Eos Companion App

Luminosus (ETC Eos Edition) is the project title for a "companion app" for consoles of the ETC Eos family.
It can display and edit cue list, fire and react to cues and show fader banks including their labels.
It is possible to trigger music playback on specific cues and there are simple effects and Sound2Light
features that can easily be connected to the consoles functions like channels, submasters or groups.
It can also convert MIDI Note-, Program- and Control-Change-Messages to OSC commands.

It is designed for touch interaction and runs on Windows, Mac, Android and iOS.

## About this ETCLabs Project
Luminosus (ETC Eos Edition) is open-source software designed to interact with Electronic Theatre Controls products. This is not official ETC software.
ETC Support is not familiar with this software and will not be able to assist if issues arise.

We also welcome pull requests for bug fixes and feature additions.

# Luminosity: Eos-only build for Raspberry Pi

This fork trims Luminosus down to ETC Eos support only (no X32, Hog 4, sACN/Art-Net or generic fixture blocks)
and adds a lightweight build that runs on a Raspberry Pi, including a Pi 3B+ with 1 GB of RAM.

## Builds

| Build | qmake option | Includes | Use on |
| --- | --- | --- | --- |
| full | none | Everything, including Sound2Light, audio playback and video | Pi 4 / Pi 5, desktop Linux |
| lite | `CONFIG+=lite` | Everything except QtMultimedia features (Sound2Light, audio playback, video, click sounds); engine runs at 30 fps | Pi 3B+ |

Every push builds `arm64` (full and lite) and `armhf` (lite) packages in GitHub Actions
(`.github/workflows/pi-build.yml`). Download them from the run's artifacts.

## Building on the Pi

On Raspberry Pi OS Lite (Trixie or Bookworm):

```
git clone https://github.com/Jlbis14/luminosity.git
cd luminosity
INSTALL_DEPS=1 ./deploy/pi/build.sh lite     # or: full
```

On a Pi 3B+ the compile can take an hour or more with `JOBS=2` (the default). Add swap if the compiler runs out of memory, or use the CI artifact instead.

Runtime packages for a prebuilt binary:

```
sudo apt install libqt5quick5 libqt5svg5 libqt5widgets5 libasound2 \
  qml-module-qtquick2 qml-module-qtquick-window2 qml-module-qtquick-controls qml-module-qtquick-controls2 \
  qml-module-qtquick-dialogs qml-module-qtgraphicaleffects
# full build only: libqt5multimedia5-plugins qml-module-qtmultimedia
```

## Booting straight into Luminosity

```
sudo mkdir -p /opt/luminosity
sudo cp build-lite/luminosity deploy/pi/luminosity-kiosk.sh /opt/luminosity/
sudo cp deploy/pi/luminosity.service /etc/systemd/system/
sudo systemctl daemon-reload && sudo systemctl enable --now luminosity
```

The service runs the app full screen on Qt's `eglfs` backend (no desktop needed) and restarts it if it exits.
Edit `User=` in the service file if your login is not `pi`. Set `LUMINOSITY_FPS` (10 to 100) to change the engine update rate.

Connect the Pi to the Eos network by Ethernet and use "Connect a Console" on the welcome screen.
Eos OSC over TCP (OSC 1.1, port 3037) is the recommended connection.

# Download

The current release for Windows, Mac and Android and more information including the manual and changelog is available on the projects website: [www.luminosus.org](https://www.luminosus.org)

# Screenshot

![screenshot](https://www.luminosus.org/img/all_blocks.png)
