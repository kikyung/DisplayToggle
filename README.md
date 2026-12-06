# DisplayToggle

**English** | [한국어](docs/readme/README.ko.md) | [日本語](docs/readme/README.ja.md) | [简体中文](docs/readme/README.zh-Hans.md) | [繁體中文](docs/readme/README.zh-Hant.md) | [Deutsch](docs/readme/README.de.md) | [Español](docs/readme/README.es.md) | [Français](docs/readme/README.fr.md)

Turn external displays off and back on from the macOS menu bar without unplugging cables. DisplayToggle keeps displays it turned off in the menu and tries to preserve the resolution, refresh rate, and arrangement of the other displays.

## Features

- Turn each display off or on from the menu bar.
- Keep displays that were turned off in the menu so you can turn them back on.
- Preserve the resolution, refresh rate, and arrangement of the other displays.
- Refuse to turn off the last active display, and recover turned-off displays automatically.
- Menu in 8 languages: English, Korean, Japanese, Simplified Chinese, Traditional Chinese, German, Spanish, and French.

## Requirements

- macOS 13 or later
- Apple Silicon or Intel Mac (Universal build)

## Install

### Download the DMG

1. Download the latest `DisplayToggle-<version>.dmg` from [Releases](https://github.com/kikyung/DisplayToggle/releases).
2. Open the DMG and drag **DisplayToggle** to **Applications**.
3. Open DisplayToggle from **Applications**. A display icon appears in the menu bar. The app has no Dock icon.

Each release also includes a `.sha256` file. To check the download:

```sh
shasum -a 256 -c DisplayToggle-<version>.dmg.sha256
```

### First launch

The app is not notarized yet, so macOS blocks the first launch. Allow it once in one of these ways:

- **macOS 15 or later:** After the warning appears, open **System Settings → Privacy & Security**, scroll down, and click **Open Anyway** next to the DisplayToggle message.
- **macOS 14 or earlier:** Right-click the app in **Applications** and choose **Open**.
- **Terminal:** Remove the quarantine flag.

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

After that, the app opens normally.

### Build from source

Requires a Swift toolchain from Xcode or the Xcode Command Line Tools.

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Finder selects the built app. Drag it to **Applications**, then open it. The build script signs the bundle ad hoc. A bundle you build yourself opens without the Gatekeeper warning on the same Mac.

## Use DisplayToggle

Click the display icon in the menu bar.

| Menu item | Action |
| --- | --- |
| Display name | Toggle the display. A checkmark means it is on. |
| Enable All | Try to turn on every display that DisplayToggle turned off. |
| About DisplayToggle | Show the version. |
| GitHub | Open this repository. |
| Buy me a coffee | Open the support page. |
| Quit | Try to turn displays back on before exiting. |

The menu follows the system language when a translation is available and falls back to English.

### Display recovery

- DisplayToggle checks that another screen is active both when it builds the menu and immediately before it turns a screen off. A built-in screen with the lid closed does not count as active.
- If a configuration change leaves no active screens, DisplayToggle tries to re-enable the displays it turned off. It also tries to recover those displays when it starts.
- If a display is unavailable, reconnect it and choose **Enable All**. Failed attempts stay eligible for recovery.

## Compatibility

DisplayToggle uses a private CoreGraphics function. macOS updates can change or remove it. If the function is unavailable, the menu disables display toggling. This private API also prevents distribution through the Mac App Store.

Some displays disappear from the macOS online list when turned off. DisplayToggle saves the information needed to recover them within the current login session before turning them off. If it cannot save that information, it leaves the display on.

## Privacy

The app does not use the network. It stores display names, UUIDs, layout information, and its recovery list locally in `~/Library/Application Support/DisplayToggle/displays.json`.

## Develop

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` reports available displays and their active state without changing the configuration. The tests use a fake display backend. Check screen toggling and layout restoration manually on the hardware you support.

### Project structure

| Path | Contents |
| --- | --- |
| `Sources/DisplayToggle` | AppKit menu and localization code |
| `Sources/DisplayToggleCore` | Display backend, safety rules, and recovery logic |
| `Resources` | Menu translations and the app icon |
| `build.sh` | Builds the Universal `DisplayToggle.app` |
| `release.sh` | Builds the release DMG and its checksum |

### Add a language

Copy `Resources/en.lproj` to a new language folder, translate the values, and keep the keys and format placeholders. Run `swift test` to check parity and `./build.sh` to bundle the translations. Add a README translation under `docs/readme/` and link it from the language bar at the top of each README.

### Release

```sh
./release.sh 0.1.2                          # builds dist/DisplayToggle-0.1.2.dmg locally
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions builds and publishes the DMG
```

Pushing a `v*` tag runs the tests, builds the Universal DMG, and attaches it with its `.sha256` file to a GitHub Release. Running the workflow manually uploads the DMG as a workflow artifact only.

Set `SIGN_IDENTITY` (Developer ID Application) and `NOTARY_PROFILE` (an `xcrun notarytool store-credentials` profile) to sign and notarize the DMG. Without them the build is signed ad hoc.

## Support

If DisplayToggle is useful to you, you can [buy me a coffee](https://buymeacoffee.com/kikyung).

## License

[MIT License](LICENSE). See the [security policy](SECURITY.md) to report a vulnerability.
