# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | **简体中文** | [繁體中文](README.zh-Hant.md) | [Deutsch](README.de.md) | [Español](README.es.md) | [Français](README.fr.md)

无需拔掉线缆，即可在 macOS 菜单栏中关闭并重新开启外接显示器。被关闭的显示器会保留在菜单中，其他显示器的分辨率、刷新率和排列也会尽量保持不变。

## 功能

- 在菜单栏中逐个关闭或开启显示器。
- 已关闭的显示器保留在菜单中，可随时重新开启。
- 保持其他显示器的分辨率、刷新率和排列。
- 不会关闭最后一台处于开启状态的显示器，并能自动恢复已关闭的显示器。
- 菜单支持 8 种语言：英语、韩语、日语、简体中文、繁体中文、德语、西班牙语和法语。

## 系统要求

- macOS 13 或更高版本
- Apple 芯片或 Intel 处理器的 Mac（通用构建）

## 安装

### 下载 DMG

1. 从 [Releases](https://github.com/kikyung/DisplayToggle/releases) 下载最新的 `DisplayToggle-<版本>.dmg`。
2. 打开 DMG，将 **DisplayToggle** 拖到 **应用程序** 文件夹。
3. 从 **应用程序** 中打开 DisplayToggle。菜单栏中会出现显示器图标。此应用不显示程序坞图标。

每个版本都附带 `.sha256` 文件。可以用以下命令校验下载的文件：

```sh
shasum -a 256 -c DisplayToggle-<版本>.dmg.sha256
```

### 首次打开

此应用尚未经过公证（notarization），因此 macOS 会阻止首次打开。请用以下任一方式允许一次：

- **macOS 15 或更高版本：** 出现警告后，打开 **系统设置 → 隐私与安全性**，向下滚动，点按 DisplayToggle 提示旁的 **仍要打开**。
- **macOS 14 或更早版本：** 在 **应用程序** 中右键点按此应用，然后选择 **打开**。
- **终端：** 移除隔离（quarantine）属性。

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

之后即可正常打开。

### 从源代码构建

需要 Xcode 或 Xcode Command Line Tools 提供的 Swift 工具链。

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

访达会选中构建好的应用。将其移到 **应用程序** 后打开。构建脚本会对应用包进行临时（ad hoc）签名。自己构建的应用在同一台 Mac 上打开时不会出现 Gatekeeper 警告。

## 使用方法

点按菜单栏中的显示器图标。

| 菜单项 | 作用 |
| --- | --- |
| 显示器名称 | 开启或关闭该显示器。勾号表示已开启。 |
| 全部开启 | 尝试重新开启 DisplayToggle 关闭的所有显示器。 |
| 关于 DisplayToggle | 显示版本。 |
| GitHub | 打开本仓库。 |
| 请我喝杯咖啡 | 打开赞助页面。 |
| 退出 | 先尝试重新开启已关闭的显示器，然后退出。 |

如果有对应的翻译，菜单会跟随系统语言；否则显示英语。

### 显示器恢复

- 在生成菜单时以及关闭屏幕之前，DisplayToggle 都会确认还有其他屏幕处于开启状态。合上盖子的内建屏幕不算作开启。
- 如果配置变化后没有任何开启的屏幕，DisplayToggle 会尝试重新开启它关闭的显示器。应用启动时也会尝试恢复。
- 如果找不到某台显示器，请重新连接后选择 **全部开启**。恢复失败的显示器仍会保留在恢复列表中。

## 兼容性

DisplayToggle 使用了 CoreGraphics 的一个私有函数。macOS 更新可能会更改或移除它；如果该函数不可用，菜单会禁用关闭显示器的功能。由于使用了私有 API，本应用无法通过 Mac App Store 分发。

部分显示器在关闭后会从 macOS 的在线显示器列表中消失。DisplayToggle 会在关闭前保存在当前登录会话中恢复所需的信息；如果无法保存，就不会关闭该显示器。

## 隐私

此应用不使用网络。它会将显示器名称、UUID、排列信息和恢复列表保存在本地的 `~/Library/Application Support/DisplayToggle/displays.json` 中。

## 开发

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` 会在不更改配置的情况下列出可用的显示器及其开启状态。测试使用模拟的显示器后端，因此请在你支持的硬件上手动检查屏幕开关和排列恢复。

### 项目结构

| 路径 | 内容 |
| --- | --- |
| `Sources/DisplayToggle` | AppKit 菜单和本地化代码 |
| `Sources/DisplayToggleCore` | 显示器后端、安全规则和恢复逻辑 |
| `Resources` | 菜单翻译和应用图标 |
| `build.sh` | 构建通用的 `DisplayToggle.app` |
| `release.sh` | 生成发布用的 DMG 及其校验和 |

### 添加语言

将 `Resources/en.lproj` 复制为新的语言文件夹，只翻译值，保留键和格式占位符。运行 `swift test` 检查翻译键是否齐全，运行 `./build.sh` 将翻译打包进应用。README 的翻译请添加到 `docs/readme/`，并在每个 README 顶部的语言列表中加上链接。

### 发布

```sh
./release.sh 0.1.2                          # 在本地生成 dist/DisplayToggle-0.1.2.dmg
git tag v0.1.2 && git push origin v0.1.2   # 由 GitHub Actions 构建并发布 DMG
```

推送 `v*` 标签后，工作流会运行测试、构建通用 DMG，并将其与 `.sha256` 文件一起附加到 GitHub Release。手动运行工作流时，只会把 DMG 上传为工作流产物。

设置 `SIGN_IDENTITY`（Developer ID Application）和 `NOTARY_PROFILE`（用 `xcrun notarytool store-credentials` 保存的配置文件）后，会对 DMG 签名并公证。未设置时使用临时签名构建。

## 支持

如果 DisplayToggle 对你有帮助，欢迎[请我喝杯咖啡](https://buymeacoffee.com/kikyung)。

## 许可证

采用 [MIT 许可证](../../LICENSE)。如需报告安全漏洞，请参阅[安全策略](../../SECURITY.md)。
