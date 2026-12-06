# DisplayToggle

[English](../../README.md) | **한국어** | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Français](README.fr.md)

케이블을 뽑지 않고 macOS 메뉴 막대에서 외장 디스플레이를 끄고 다시 켭니다. 끈 디스플레이는 메뉴에 남아 있어 언제든 다시 켤 수 있고, 나머지 디스플레이의 해상도, 주사율, 배치는 최대한 그대로 유지합니다.

## 주요 기능

- 메뉴 막대에서 디스플레이를 하나씩 끄고 켭니다.
- 끈 디스플레이를 메뉴에 남겨 두어 다시 켤 수 있습니다.
- 나머지 디스플레이의 해상도, 주사율, 배치를 유지합니다.
- 마지막으로 켜진 화면은 끄지 않으며, 꺼 둔 디스플레이를 자동으로 복구합니다.
- 메뉴는 8개 언어를 지원합니다: 영어, 한국어, 일본어, 중국어 간체, 중국어 번체, 독일어, 스페인어, 프랑스어.

## 요구 사항

- macOS 13 이상
- Apple Silicon 또는 Intel Mac (Universal 빌드)

## 설치

### DMG 다운로드

1. [Releases](https://github.com/kikyung/DisplayToggle/releases)에서 최신 `DisplayToggle-<버전>.dmg`를 내려받습니다.
2. DMG를 열고 **DisplayToggle**을 **응용 프로그램**(Applications)으로 끌어다 놓습니다.
3. **응용 프로그램**에서 DisplayToggle을 엽니다. 메뉴 막대에 디스플레이 아이콘이 나타납니다. Dock 아이콘은 없습니다.

릴리스마다 `.sha256` 파일이 함께 올라갑니다. 내려받은 파일은 다음 명령으로 확인할 수 있습니다.

```sh
shasum -a 256 -c DisplayToggle-<버전>.dmg.sha256
```

### 처음 실행하기

아직 공증(notarization)을 받지 않은 앱이라 macOS가 첫 실행을 막습니다. 아래 방법 중 하나로 한 번만 허용하면 됩니다.

- **macOS 15 이상:** 경고가 나타난 뒤 **시스템 설정 → 개인정보 보호 및 보안**을 열고 아래로 스크롤해 DisplayToggle 안내 옆의 **그래도 열기**를 누릅니다.
- **macOS 14 이하:** **응용 프로그램**에서 앱을 우클릭하고 **열기**를 선택합니다.
- **터미널:** 격리(quarantine) 속성을 지웁니다.

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

그다음부터는 평소처럼 열립니다.

### 소스에서 빌드하기

Xcode 또는 Xcode Command Line Tools의 Swift 툴체인이 필요합니다.

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Finder에서 빌드된 앱이 선택됩니다. **응용 프로그램**으로 옮긴 뒤 여세요. 빌드 스크립트는 번들을 ad-hoc 서명합니다. 직접 빌드한 앱은 같은 Mac에서 Gatekeeper 경고 없이 열립니다.

## 사용법

메뉴 막대의 디스플레이 아이콘을 누릅니다.

| 메뉴 항목 | 동작 |
| --- | --- |
| 디스플레이 이름 | 디스플레이를 끄거나 켭니다. 체크 표시는 켜져 있다는 뜻입니다. |
| 모두 켜기 | DisplayToggle이 끈 디스플레이를 모두 다시 켜 봅니다. |
| DisplayToggle 정보 | 버전을 보여 줍니다. |
| GitHub | 이 저장소를 엽니다. |
| 커피 한 잔 사주기 | 후원 페이지를 엽니다. |
| 종료 | 끈 디스플레이를 다시 켜 본 뒤 종료합니다. |

메뉴는 번역이 있으면 시스템 언어를 따르고, 없으면 영어로 표시합니다.

### 디스플레이 복구

- 메뉴를 만들 때와 화면을 끄기 직전에 다른 화면이 켜져 있는지 확인합니다. 덮개를 닫은 내장 화면은 켜진 화면으로 치지 않습니다.
- 구성이 바뀌어 켜진 화면이 하나도 남지 않으면, 꺼 둔 디스플레이를 다시 켜 봅니다. 앱을 시작할 때도 복구를 시도합니다.
- 디스플레이를 찾을 수 없다면 다시 연결한 뒤 **모두 켜기**를 누르세요. 실패한 디스플레이는 계속 복구 대상으로 남습니다.

## 호환성

DisplayToggle은 CoreGraphics의 비공개 함수를 사용합니다. macOS 업데이트로 이 함수가 바뀌거나 사라질 수 있으며, 사용할 수 없으면 메뉴에서 디스플레이 끄기가 비활성화됩니다. 비공개 API를 쓰기 때문에 Mac App Store로는 배포할 수 없습니다.

일부 디스플레이는 끄면 macOS의 온라인 디스플레이 목록에서 사라집니다. DisplayToggle은 끄기 전에 현재 로그인 세션 안에서 복구하는 데 필요한 정보를 저장하고, 저장하지 못하면 디스플레이를 끄지 않습니다.

## 개인정보

앱은 네트워크를 사용하지 않습니다. 디스플레이 이름, UUID, 배치 정보, 복구 목록을 `~/Library/Application Support/DisplayToggle/displays.json`에 로컬로 저장합니다.

## 개발

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list`는 구성을 바꾸지 않고 사용 가능한 디스플레이와 켜짐 상태를 출력합니다. 테스트는 가짜 디스플레이 백엔드를 사용하므로, 화면 끄고 켜기와 배치 복원은 지원하는 하드웨어에서 직접 확인하세요.

### 프로젝트 구조

| 경로 | 내용 |
| --- | --- |
| `Sources/DisplayToggle` | AppKit 메뉴와 다국어 처리 코드 |
| `Sources/DisplayToggleCore` | 디스플레이 백엔드, 안전 규칙, 복구 로직 |
| `Resources` | 메뉴 번역과 앱 아이콘 |
| `build.sh` | Universal `DisplayToggle.app` 빌드 |
| `release.sh` | 릴리스용 DMG와 체크섬 생성 |

### 언어 추가

`Resources/en.lproj`를 새 언어 폴더로 복사하고 값만 번역합니다. 키와 서식 자리표시자는 그대로 둡니다. `swift test`로 번역 키가 모두 있는지 확인하고, `./build.sh`로 번역을 번들에 넣습니다. README 번역은 `docs/readme/`에 추가하고 각 README 상단의 언어 목록에 링크를 답니다.

### 릴리스

```sh
./release.sh 0.1.2                          # 로컬에서 dist/DisplayToggle-0.1.2.dmg 생성
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions가 DMG를 빌드해 게시
```

`v*` 태그를 푸시하면 테스트를 실행하고 Universal DMG를 빌드한 뒤, `.sha256` 파일과 함께 GitHub Release에 올립니다. 워크플로를 수동으로 실행하면 DMG를 워크플로 아티팩트로만 올립니다.

`SIGN_IDENTITY`(Developer ID Application)와 `NOTARY_PROFILE`(`xcrun notarytool store-credentials`로 저장한 프로필)을 설정하면 DMG를 서명하고 공증합니다. 설정하지 않으면 ad-hoc 서명으로 빌드합니다.

## 후원

DisplayToggle이 도움이 되었다면 [커피 한 잔 사주세요](https://buymeacoffee.com/kikyung).

## 라이선스

[MIT 라이선스](../../LICENSE)를 따릅니다. 보안 취약점은 [보안 정책](../../SECURITY.md)에 따라 제보해 주세요.
