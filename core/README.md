# AppTouch core

The part of AppTouch that another package can ship: touch, recording, typing, the screen stream and Python scripts, without the app, the on-screen panel and the web dashboard.

`core.json` lists everything a host needs. Paths are relative to the repository root.

| Key | Meaning |
|---|---|
| `flags`, `include` | clang options for every source; treat `.xm` as Objective-C++. For rootless add `core/include/rootless`, for RootHide its own `roothide.h` and `libroothide.tbd` |
| `parts.touch` | dylib for SpringBoard; it listens on `127.0.0.1:6000` |
| `parts.keys` | dylib for apps with a UI; it types the text |
| `parts.runner` | program started by launchd with `runner.plist`; it starts the Python scripts |
| `python` | folder to install as `/usr/share/zxtouch/python` |

The host also runs `setup-rootless.sh` or `setup-roothide.sh` in its postinst, pre-depends on `python3`, and conflicts with `com.ias.apptouch`: both would listen on port 6000.

Theos is not needed: keep Logos directives (`%hook`, `%c`, `%ctor`) out of the listed sources.
