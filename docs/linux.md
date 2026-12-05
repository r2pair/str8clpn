# App menu on Linux

STR8CLPN is a portable app, so it doesn't install anything on your system and it is not in the app menu by default.

But you can add it yourself with an icon and a desktop entry. First download the icon:

```sh
mkdir -p ~/.local/share/icons/hicolor/scalable/apps
curl -fsSLo ~/.local/share/icons/hicolor/scalable/apps/str8clpn.svg https://raw.githubusercontent.com/r2pair/str8clpn/main/assets/str8clpn.svg
```

Then save this as `~/.local/share/applications/str8clpn.desktop` and change the Exec line to where you unzipped the app:

```ini
[Desktop Entry]
Type=Application
Name=STR8CLPN
Exec=/path/to/STR8CLPN/STR8CLPN
Icon=str8clpn
Categories=AudioVideo;Video;
StartupWMClass=str8clpn
```

The file has to be named str8clpn.desktop, otherwise the taskbar doesn't use the icon for the window.
