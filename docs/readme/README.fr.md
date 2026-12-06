# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Deutsch](README.de.md) | [Español](README.es.md) | **Français**

Éteignez et rallumez vos écrans externes depuis la barre des menus de macOS, sans débrancher de câble. Les écrans éteints restent dans le menu, et DisplayToggle s’efforce de conserver la résolution, la fréquence de rafraîchissement et la disposition des autres écrans.

## Fonctionnalités

- Éteindre ou allumer chaque écran depuis la barre des menus.
- Les écrans éteints restent dans le menu pour pouvoir les rallumer.
- Conserver la résolution, la fréquence de rafraîchissement et la disposition des autres écrans.
- Ne jamais éteindre le dernier écran actif, et rallumer automatiquement les écrans éteints.
- Menu disponible en 8 langues : anglais, coréen, japonais, chinois simplifié, chinois traditionnel, allemand, espagnol et français.

## Configuration requise

- macOS 13 ou version ultérieure
- Mac avec puce Apple ou processeur Intel (build universel)

## Installation

### Télécharger le DMG

1. Téléchargez le dernier `DisplayToggle-<version>.dmg` depuis [Releases](https://github.com/kikyung/DisplayToggle/releases).
2. Ouvrez le DMG et faites glisser **DisplayToggle** vers **Applications**.
3. Ouvrez DisplayToggle depuis **Applications**. Une icône d’écran apparaît dans la barre des menus. L’app n’a pas d’icône dans le Dock.

Chaque version inclut aussi un fichier `.sha256`. Pour vérifier le téléchargement :

```sh
shasum -a 256 -c DisplayToggle-<version>.dmg.sha256
```

### Premier lancement

L’app n’est pas encore notariée, donc macOS bloque le premier lancement. Autorisez-la une seule fois de l’une des façons suivantes :

- **macOS 15 ou ultérieur :** après l’avertissement, ouvrez **Réglages Système → Confidentialité et sécurité**, faites défiler vers le bas et cliquez sur **Ouvrir quand même** à côté du message concernant DisplayToggle.
- **macOS 14 ou antérieur :** dans **Applications**, faites un clic droit sur l’app et choisissez **Ouvrir**.
- **Terminal :** supprimez l’attribut de quarantaine.

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

Ensuite, l’app s’ouvre normalement.

### Compiler depuis les sources

Nécessite une chaîne d’outils Swift fournie par Xcode ou les Xcode Command Line Tools.

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Le Finder sélectionne l’app compilée. Faites-la glisser vers **Applications**, puis ouvrez-la. Le script de compilation signe le paquet ad hoc. Une app que vous compilez vous-même s’ouvre sans avertissement de Gatekeeper sur le même Mac.

## Utilisation

Cliquez sur l’icône d’écran dans la barre des menus.

| Élément du menu | Action |
| --- | --- |
| Nom de l’écran | Allume ou éteint l’écran. Une coche indique qu’il est allumé. |
| Tout allumer | Tente de rallumer tous les écrans éteints par DisplayToggle. |
| À propos de DisplayToggle | Affiche la version. |
| GitHub | Ouvre ce dépôt. |
| Offrez-moi un café | Ouvre la page de soutien. |
| Quitter | Tente de rallumer les écrans éteints, puis quitte l’app. |

Le menu suit la langue du système lorsqu’une traduction existe, et utilise l’anglais sinon.

### Récupération des écrans

- DisplayToggle vérifie qu’un autre écran est actif au moment de construire le menu et juste avant d’éteindre un écran. Un écran intégré dont le couvercle est fermé ne compte pas comme actif.
- Si un changement de configuration ne laisse aucun écran actif, DisplayToggle tente de rallumer les écrans qu’il a éteints. Il tente aussi de les récupérer à son démarrage.
- Si un écran est indisponible, rebranchez-le puis choisissez **Tout allumer**. Les tentatives échouées restent en attente de récupération.

## Compatibilité

DisplayToggle utilise une fonction privée de CoreGraphics. Les mises à jour de macOS peuvent la modifier ou la supprimer. Si elle n’est pas disponible, le menu désactive l’extinction des écrans. Cette API privée empêche aussi la distribution sur le Mac App Store.

Certains écrans disparaissent de la liste des écrans actifs de macOS une fois éteints. Avant de les éteindre, DisplayToggle enregistre les informations nécessaires pour les récupérer pendant la session en cours. S’il ne peut pas les enregistrer, il laisse l’écran allumé.

## Confidentialité

L’app n’utilise pas le réseau. Elle enregistre localement les noms des écrans, leurs UUID, les informations de disposition et sa liste de récupération dans `~/Library/Application Support/DisplayToggle/displays.json`.

## Développement

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` affiche les écrans disponibles et leur état sans modifier la configuration. Les tests utilisent un backend d’écran simulé. Vérifiez manuellement l’extinction, l’allumage et la restauration de la disposition sur le matériel que vous prenez en charge.

### Structure du projet

| Chemin | Contenu |
| --- | --- |
| `Sources/DisplayToggle` | Menu AppKit et code de localisation |
| `Sources/DisplayToggleCore` | Backend d’écran, règles de sécurité et logique de récupération |
| `Resources` | Traductions du menu et icône de l’app |
| `build.sh` | Compile la `DisplayToggle.app` universelle |
| `release.sh` | Crée le DMG de la version et sa somme de contrôle |

### Ajouter une langue

Copiez `Resources/en.lproj` dans un nouveau dossier de langue, traduisez les valeurs et conservez les clés ainsi que les espaces réservés de format. Lancez `swift test` pour vérifier qu’aucune clé ne manque, puis `./build.sh` pour intégrer les traductions au paquet. Ajoutez la traduction du README dans `docs/readme/` et liez-la depuis la barre des langues en haut de chaque README.

### Publier une version

```sh
./release.sh 0.1.2                          # crée dist/DisplayToggle-0.1.2.dmg en local
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions compile et publie le DMG
```

Pousser une étiquette `v*` lance les tests, compile le DMG universel et l’attache, avec son fichier `.sha256`, à une GitHub Release. Une exécution manuelle du workflow téléverse uniquement le DMG en tant qu’artefact.

Définissez `SIGN_IDENTITY` (Developer ID Application) et `NOTARY_PROFILE` (un profil enregistré avec `xcrun notarytool store-credentials`) pour signer et notarier le DMG. Sans elles, la compilation est signée ad hoc.

## Soutien

Si DisplayToggle vous est utile, vous pouvez [m’offrir un café](https://buymeacoffee.com/kikyung).

## Licence

[Licence MIT](../../LICENSE). Pour signaler une vulnérabilité, consultez la [politique de sécurité](../../SECURITY.md).
