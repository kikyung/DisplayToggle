# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Deutsch](README.de.md) | **Español** | [Français](README.fr.md)

Apaga y vuelve a encender pantallas externas desde la barra de menús de macOS sin desconectar cables. Las pantallas apagadas permanecen en el menú, y DisplayToggle intenta conservar la resolución, la frecuencia de actualización y la disposición de las demás pantallas.

## Funciones

- Apaga o enciende cada pantalla desde la barra de menús.
- Las pantallas apagadas permanecen en el menú para que puedas volver a encenderlas.
- Conserva la resolución, la frecuencia de actualización y la disposición de las demás pantallas.
- Nunca apaga la última pantalla activa y recupera automáticamente las pantallas apagadas.
- Menú en 8 idiomas: inglés, coreano, japonés, chino simplificado, chino tradicional, alemán, español y francés.

## Requisitos

- macOS 13 o posterior
- Mac con chip de Apple o procesador Intel (compilación universal)

## Instalación

### Descargar el DMG

1. Descarga el `DisplayToggle-<versión>.dmg` más reciente desde [Releases](https://github.com/kikyung/DisplayToggle/releases).
2. Abre el DMG y arrastra **DisplayToggle** a **Aplicaciones**.
3. Abre DisplayToggle desde **Aplicaciones**. Aparecerá un icono de pantalla en la barra de menús. La app no muestra icono en el Dock.

Cada versión incluye también un archivo `.sha256`. Para comprobar la descarga:

```sh
shasum -a 256 -c DisplayToggle-<versión>.dmg.sha256
```

### Primer inicio

La app aún no está notarizada, así que macOS bloquea el primer inicio. Permítela una sola vez de una de estas formas:

- **macOS 15 o posterior:** Cuando aparezca el aviso, abre **Ajustes del Sistema → Privacidad y seguridad**, desplázate hacia abajo y haz clic en **Abrir igualmente** junto al mensaje de DisplayToggle.
- **macOS 14 o anterior:** En **Aplicaciones**, haz clic con el botón derecho en la app y elige **Abrir**.
- **Terminal:** Elimina el atributo de cuarentena.

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

A partir de entonces, la app se abre con normalidad.

### Compilar desde el código fuente

Requiere una cadena de herramientas de Swift de Xcode o de las Xcode Command Line Tools.

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

El Finder selecciona la app compilada. Arrástrala a **Aplicaciones** y ábrela. El script de compilación firma el paquete ad hoc. Una app que compilas tú mismo se abre sin el aviso de Gatekeeper en el mismo Mac.

## Uso

Haz clic en el icono de pantalla de la barra de menús.

| Elemento del menú | Acción |
| --- | --- |
| Nombre de la pantalla | Enciende o apaga la pantalla. Una marca indica que está encendida. |
| Encender todas | Intenta encender todas las pantallas que apagó DisplayToggle. |
| Acerca de DisplayToggle | Muestra la versión. |
| GitHub | Abre este repositorio. |
| Invítame a un café | Abre la página de apoyo. |
| Salir | Intenta volver a encender las pantallas apagadas y luego sale. |

El menú sigue el idioma del sistema cuando hay una traducción disponible y, si no, usa el inglés.

### Recuperación de pantallas

- DisplayToggle comprueba que haya otra pantalla activa al crear el menú y justo antes de apagar una pantalla. Una pantalla integrada con la tapa cerrada no cuenta como activa.
- Si un cambio de configuración deja sin pantallas activas, DisplayToggle intenta volver a encender las pantallas que apagó. También intenta recuperarlas al iniciarse.
- Si una pantalla no está disponible, vuelve a conectarla y elige **Encender todas**. Los intentos fallidos siguen pendientes de recuperación.

## Compatibilidad

DisplayToggle usa una función privada de CoreGraphics. Las actualizaciones de macOS pueden cambiarla o eliminarla. Si la función no está disponible, el menú desactiva el apagado de pantallas. Por usar esta API privada, la app no puede distribuirse en la Mac App Store.

Algunas pantallas desaparecen de la lista de pantallas activas de macOS al apagarse. Antes de apagarlas, DisplayToggle guarda la información necesaria para recuperarlas dentro de la sesión actual. Si no puede guardarla, deja la pantalla encendida.

## Privacidad

La app no usa la red. Guarda localmente los nombres de las pantallas, sus UUID, la información de disposición y su lista de recuperación en `~/Library/Application Support/DisplayToggle/displays.json`.

## Desarrollo

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` muestra las pantallas disponibles y su estado sin cambiar la configuración. Las pruebas usan un backend de pantallas simulado. Comprueba manualmente el apagado y encendido y la restauración de la disposición en el hardware que admitas.

### Estructura del proyecto

| Ruta | Contenido |
| --- | --- |
| `Sources/DisplayToggle` | Menú de AppKit y código de localización |
| `Sources/DisplayToggleCore` | Backend de pantallas, reglas de seguridad y lógica de recuperación |
| `Resources` | Traducciones del menú e icono de la app |
| `build.sh` | Compila la `DisplayToggle.app` universal |
| `release.sh` | Crea el DMG de la versión y su suma de comprobación |

### Añadir un idioma

Copia `Resources/en.lproj` a una nueva carpeta de idioma, traduce los valores y conserva las claves y los marcadores de formato. Ejecuta `swift test` para comprobar que no falte ninguna clave y `./build.sh` para incluir las traducciones en el paquete. Añade la traducción del README en `docs/readme/` y enlázala desde la barra de idiomas al inicio de cada README.

### Publicar una versión

```sh
./release.sh 0.1.2                          # crea dist/DisplayToggle-0.1.2.dmg en local
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions compila y publica el DMG
```

Al subir una etiqueta `v*`, se ejecutan las pruebas, se compila el DMG universal y se adjunta junto con su archivo `.sha256` a una GitHub Release. Si ejecutas el flujo de trabajo manualmente, el DMG solo se sube como artefacto del flujo.

Define `SIGN_IDENTITY` (Developer ID Application) y `NOTARY_PROFILE` (un perfil guardado con `xcrun notarytool store-credentials`) para firmar y notarizar el DMG. Sin ellas, la compilación se firma ad hoc.

## Apoyo

Si DisplayToggle te resulta útil, puedes [invitarme a un café](https://buymeacoffee.com/kikyung).

## Licencia

[Licencia MIT](../../LICENSE). Para informar de una vulnerabilidad, consulta la [política de seguridad](../../SECURITY.md).
