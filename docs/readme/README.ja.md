# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | **日本語** | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Français](README.fr.md)

ケーブルを抜かずに、macOS のメニューバーから外部ディスプレイをオフにしたり、再びオンにしたりできます。オフにしたディスプレイはメニューに残り、他のディスプレイの解像度、リフレッシュレート、配置はできるだけそのまま保たれます。

## 主な機能

- メニューバーからディスプレイを1台ずつオン・オフできます。
- オフにしたディスプレイをメニューに残し、あとでオンに戻せます。
- 他のディスプレイの解像度、リフレッシュレート、配置を保ちます。
- 最後にオンになっている画面はオフにせず、オフにしたディスプレイを自動で復旧します。
- メニューは8言語に対応しています: 英語、韓国語、日本語、簡体字中国語、繁体字中国語、ドイツ語、スペイン語、フランス語。

## 動作環境

- macOS 13 以降
- Apple シリコンまたは Intel 搭載の Mac (Universal ビルド)

## インストール

### DMG をダウンロード

1. [Releases](https://github.com/kikyung/DisplayToggle/releases) から最新の `DisplayToggle-<バージョン>.dmg` をダウンロードします。
2. DMG を開き、**DisplayToggle** を **アプリケーション** フォルダにドラッグします。
3. **アプリケーション** から DisplayToggle を開きます。メニューバーにディスプレイのアイコンが表示されます。Dock にはアイコンが出ません。

各リリースには `.sha256` ファイルも含まれます。ダウンロードしたファイルは次のコマンドで確認できます。

```sh
shasum -a 256 -c DisplayToggle-<バージョン>.dmg.sha256
```

### 初回起動

このアプリはまだ公証 (notarization) を受けていないため、macOS が初回起動をブロックします。次のいずれかの方法で一度だけ許可してください。

- **macOS 15 以降:** 警告が出たあと **システム設定 → プライバシーとセキュリティ** を開き、下にスクロールして DisplayToggle のメッセージの横にある **このまま開く** をクリックします。
- **macOS 14 以前:** **アプリケーション** でアプリを右クリックし、**開く** を選びます。
- **ターミナル:** 検疫 (quarantine) 属性を削除します。

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

以降は通常どおり開けます。

### ソースからビルド

Xcode または Xcode Command Line Tools の Swift ツールチェーンが必要です。

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Finder でビルドされたアプリが選択されます。**アプリケーション** に移動してから開いてください。ビルドスクリプトはバンドルにアドホック署名を行います。自分でビルドしたアプリは、同じ Mac では Gatekeeper の警告なしに開けます。

## 使い方

メニューバーのディスプレイアイコンをクリックします。

| メニュー項目 | 動作 |
| --- | --- |
| ディスプレイ名 | ディスプレイをオン・オフします。チェックマークはオンを表します。 |
| すべてオンにする | DisplayToggle がオフにしたディスプレイをすべてオンに戻そうとします。 |
| DisplayToggleについて | バージョンを表示します。 |
| GitHub | このリポジトリを開きます。 |
| コーヒーをおごる | 支援ページを開きます。 |
| 終了 | オフにしたディスプレイをオンに戻そうとしてから終了します。 |

メニューは翻訳があればシステムの言語に従い、なければ英語で表示されます。

### ディスプレイの復旧

- メニューを作るときと、画面をオフにする直前に、他の画面がオンになっているかを確認します。蓋を閉じた内蔵画面はオンとして数えません。
- 構成の変更でオンの画面がなくなった場合は、オフにしたディスプレイを再びオンにしようとします。アプリの起動時にも復旧を試みます。
- ディスプレイが見つからない場合は、接続し直してから **すべてオンにする** を選んでください。失敗したディスプレイは引き続き復旧の対象になります。

## 互換性

DisplayToggle は CoreGraphics の非公開関数を使用しています。macOS のアップデートでこの関数が変更または削除される可能性があり、使用できない場合はメニューでディスプレイのオフが無効になります。非公開 API を使うため、Mac App Store では配布できません。

一部のディスプレイは、オフにすると macOS のオンラインディスプレイの一覧から消えます。DisplayToggle はオフにする前に、現在のログインセッション内で復旧するのに必要な情報を保存します。保存できない場合はディスプレイをオフにしません。

## プライバシー

アプリはネットワークを使用しません。ディスプレイ名、UUID、配置情報、復旧リストを `~/Library/Application Support/DisplayToggle/displays.json` にローカル保存します。

## 開発

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` は構成を変更せずに、使用できるディスプレイとそのオン・オフの状態を出力します。テストは疑似ディスプレイバックエンドを使うため、画面のオン・オフと配置の復元は、対応するハードウェアで手動で確認してください。

### プロジェクト構成

| パス | 内容 |
| --- | --- |
| `Sources/DisplayToggle` | AppKit のメニューとローカライズのコード |
| `Sources/DisplayToggleCore` | ディスプレイバックエンド、安全ルール、復旧ロジック |
| `Resources` | メニューの翻訳とアプリアイコン |
| `build.sh` | Universal の `DisplayToggle.app` をビルド |
| `release.sh` | リリース用の DMG とチェックサムを作成 |

### 言語の追加

`Resources/en.lproj` を新しい言語のフォルダにコピーし、値だけを翻訳します。キーと書式のプレースホルダはそのまま残してください。`swift test` で翻訳キーがそろっているかを確認し、`./build.sh` で翻訳をバンドルに含めます。README の翻訳は `docs/readme/` に追加し、各 README 上部の言語一覧にリンクを追加します。

### リリース

```sh
./release.sh 0.1.2                          # ローカルで dist/DisplayToggle-0.1.2.dmg を作成
git tag v0.1.2 && git push origin v0.1.2   # GitHub Actions が DMG をビルドして公開
```

`v*` タグをプッシュすると、テストを実行して Universal DMG をビルドし、`.sha256` ファイルと一緒に GitHub Release に添付します。ワークフローを手動で実行した場合は、DMG をワークフローのアーティファクトとしてのみアップロードします。

`SIGN_IDENTITY` (Developer ID Application) と `NOTARY_PROFILE` (`xcrun notarytool store-credentials` で保存したプロファイル) を設定すると、DMG に署名して公証します。設定しない場合はアドホック署名でビルドします。

## サポート

DisplayToggle が役に立ったら、[コーヒーをおごって](https://buymeacoffee.com/kikyung)いただけるとうれしいです。

## ライセンス

[MIT ライセンス](../../LICENSE)です。脆弱性の報告は[セキュリティポリシー](../../SECURITY.md)をご覧ください。
