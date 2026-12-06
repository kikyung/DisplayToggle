# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | **Deutsch** | [Español](README.es.md) | [Français](README.fr.md)

Schalte externe Displays über die macOS-Menüleiste aus und wieder ein, ohne Kabel abzuziehen. Ausgeschaltete Displays bleiben im Menü, und DisplayToggle versucht, Auflösung, Bildwiederholrate und Anordnung der anderen Displays beizubehalten.

## Funktionen

- Displays einzeln über die Menüleiste aus- und einschalten.
- Ausgeschaltete Displays bleiben im Menü, damit du sie wieder einschalten kannst.
- Auflösung, Bildwiederholrate und Anordnung der anderen Displays bleiben erhalten.
- Das letzte aktive Display wird nie ausgeschaltet, und ausgeschaltete Displays werden automatisch wiederhergestellt.
- Menü in 8 Sprachen: Englisch, Koreanisch, Japanisch, vereinfachtes Chinesisch, traditionelles Chinesisch, Deutsch, Spanisch und Französisch.

## Voraussetzungen

- macOS 13 oder neuer
- Mac mit Apple Chip oder Intel-Prozessor (Universal-Build)

## Installation

### DMG herunterladen

1. Lade die neueste `DisplayToggle-<Version>.dmg` unter [Releases](https://github.com/kikyung/DisplayToggle/releases) herunter.
2. Öffne die DMG und ziehe **DisplayToggle** in den Ordner **Programme**.
3. Öffne DisplayToggle aus **Programme**. In der Menüleiste erscheint ein Display-Symbol. Die App hat kein Dock-Symbol.

Jedes Release enthält auch eine `.sha256`-Datei. So prüfst du den Download:

```sh
shasum -a 256 -c DisplayToggle-<Version>.dmg.sha256
```

### Erster Start

Die App ist noch nicht notariell beglaubigt, deshalb blockiert macOS den ersten Start. Erlaube sie einmalig auf eine der folgenden Arten:

- **macOS 15 oder neuer:** Öffne nach der Warnung **Systemeinstellungen → Datenschutz & Sicherheit**, scrolle nach unten und klicke neben dem Hinweis zu DisplayToggle auf **Dennoch öffnen**.
- **macOS 14 oder älter:** Klicke in **Programme** mit der rechten Maustaste auf die App und wähle **Öffnen**.
- **Terminal:** Entferne das Quarantäne-Attribut.

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

Danach öffnet sich die App ganz normal.

### Aus dem Quellcode bauen

Erfordert eine Swift-Toolchain aus Xcode oder den Xcode Command Line Tools.

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Der Finder wählt die gebaute App aus. Ziehe sie nach **Programme** und öffne sie. Das Build-Skript signiert das Bundle ad hoc. Eine selbst gebaute App öffnet sich auf demselben Mac ohne Gatekeeper-Warnung.

## Verwendung

Klicke auf das Display-Symbol in der Menüleiste.

| Menüpunkt | Aktion |
| --- | --- |
| Displayname | Schaltet das Display ein oder aus. Ein Häkchen bedeutet, dass es eingeschaltet ist. |
| Alle einschalten | Versucht, alle von DisplayToggle ausgeschalteten Displays wieder einzuschalten. |
| Über DisplayToggle | Zeigt die Version an. |
| GitHub | Öffnet dieses Repository. |
| Spendiere mir einen Kaffee | Öffnet die Unterstützungsseite. |
| Beenden | Versucht, ausgeschaltete Displays wieder einzuschalten, und beendet dann die App. |

Das Menü folgt der Systemsprache, wenn eine Übersetzung vorhanden ist, und verwendet sonst Englisch.

### Wiederherstellung von Displays

- DisplayToggle prüft beim Erstellen des Menüs und unmittelbar vor dem Ausschalten, ob noch ein anderer Bildschirm aktiv ist. Ein eingebauter Bildschirm bei geschlossenem Deckel zählt nicht als aktiv.
- Wenn nach einer Konfigurationsänderung kein Bildschirm mehr aktiv ist, versucht DisplayToggle, die ausgeschalteten Displays wieder einzuschalten. Auch beim Start versucht die App, diese Displays wiederherzustellen.
- Wenn ein Display nicht verfügbar ist, schließe es erneut an und wähle **Alle einschalten**. Fehlgeschlagene Versuche bleiben für die Wiederherstellung vorgemerkt.

## Kompatibilität

DisplayToggle verwendet eine private CoreGraphics-Funktion. macOS-Updates können sie ändern oder entfernen. Ist die Funktion nicht verfügbar, deaktiviert das Menü das Ausschalten von Displays. Wegen dieser privaten API kann die App nicht über den Mac App Store vertrieben werden.

Manche Displays verschwinden nach dem Ausschalten aus der Liste der aktiven Displays von macOS. DisplayToggle speichert vor dem Ausschalten die Informationen, die zur Wiederherstellung innerhalb der aktuellen Anmeldesitzung nötig sind. Kann es diese nicht speichern, bleibt das Display eingeschaltet.

## Datenschutz

Die App nutzt kein Netzwerk. Sie speichert Displaynamen, UUIDs, Anordnungsdaten und ihre Wiederherstellungsliste lokal in `~/Library/Application Support/DisplayToggle/displays.json`.

## Entwicklung

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` gibt die verfügbaren Displays und ihren Status aus, ohne die Konfiguration zu ändern. Die Tests verwenden ein simuliertes Display-Backend. Prüfe das Ein- und Ausschalten und die Wiederherstellung der Anordnung manuell auf der unterstützten Hardware.

### Projektstruktur

| Pfad | Inhalt |
| --- | --- |
| `Sources/DisplayToggle` | AppKit-Menü und Lokalisierungscode |
| `Sources/DisplayToggleCore` | Display-Backend, Sicherheitsregeln und Wiederherstellungslogik |
| `Resources` | Menüübersetzungen und App-Symbol |
| `build.sh` | Baut die Universal-`DisplayToggle.app` |
| `release.sh` | Erstellt die Release-DMG und ihre Prüfsumme |

### Sprache hinzufügen

Kopiere `Resources/en.lproj` in einen neuen Sprachordner, übersetze die Werte und lass Schlüssel und Formatplatzhalter unverändert. Führe `swift test` aus, um die Vollständigkeit der Schlüssel zu prüfen, und `./build.sh`, um die Übersetzungen ins Bundle aufzunehmen. Lege eine README-Übersetzung unter `docs/readme/` an und verlinke sie in der Sprachleiste oben in jeder README.

### Release

```sh
./release.sh 0.1.2                          # erstellt lokal dist/DisplayToggle-0.1.2.dmg
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions baut und veröffentlicht die DMG
```

Beim Pushen eines `v*`-Tags laufen die Tests, die Universal-DMG wird gebaut und zusammen mit ihrer `.sha256`-Datei an ein GitHub Release angehängt. Bei manueller Ausführung des Workflows wird die DMG nur als Workflow-Artefakt hochgeladen.

Setze `SIGN_IDENTITY` (Developer ID Application) und `NOTARY_PROFILE` (ein mit `xcrun notarytool store-credentials` gespeichertes Profil), um die DMG zu signieren und notariell beglaubigen zu lassen. Ohne diese Variablen wird ad hoc signiert.

## Unterstützung

Wenn dir DisplayToggle hilft, kannst du mir [einen Kaffee spendieren](https://buymeacoffee.com/kikyung).

## Lizenz

[MIT-Lizenz](../../LICENSE). Sicherheitslücken meldest du gemäß der [Sicherheitsrichtlinie](../../SECURITY.md).
