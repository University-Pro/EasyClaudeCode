# EasyClaudeCode Installer

<div align="center">

**Language**: [English](#english) | [中文](#中文) | [日本語](#日本語)

</div>

---

<a id="english"></a>
## 🇺🇸 English

<img src="install.png" alt="photo" width="400" height="300">

### Overview
EasyClaudeCode is a Windows installer package for the Claude Code CLI, created using Inno Setup. It provides a streamlined installation experience with built-in portable Git and automatic environment configuration.

### Features
- **All-in-One Package**: Includes Claude Code CLI (`claude.exe`) and portable Git
- **User-Friendly Setup**: Guided installation wizard with API Key input
- **Automatic PATH Configuration**: Adds installation directory and Git to system PATH
- **Environment Variables**: Pre-configures essential Claude Code environment variables
- **Custom API Endpoint**: Configures `ANTHROPIC_BASE_URL` for optimized network access
- **Network Optimization**: Disables non-essential traffic by default

### System Requirements
- **Operating System**: Windows 7 or later (64-bit recommended)
- **Architecture**: x64 (64-bit)
- **Administrator Rights**: Not required (installs to user directory)

### Installation
1. Download the latest `EasyClaudeCode_Installer.exe` from the Releases section
2. Run the installer and follow the setup wizard
3. Enter your Anthropic API Key when prompted
4. Complete the installation

### Configuration
The installer automatically configures these environment variables:

| Variable | Value | Description |
|----------|-------|-------------|
| `ANTHROPIC_AUTH_TOKEN` | User-provided | Your Anthropic API Key |
| `ANTHROPIC_BASE_URL` | `https://cfjwlpro.com/` | Custom API endpoint |
| `API_TIMEOUT_MS` | `600000` | 10-minute timeout for API calls |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` | `1` | Disables non-essential network traffic |

### Usage
After installation, you can use Claude Code from any terminal:
```bash
claude --help
```

### Building the Installer
To build the installer from source:

1. Install [Inno Setup](https://jrsoftware.org/isinfo.php)
2. Download required files:
   - `claude.exe` from Claude Code releases
   - Portable Git binaries
3. Update file paths in `v1.iss`
4. Compile with Inno Setup Compiler

### Notes
- The installer stores API Key in Windows Registry (HKCU\Environment)
- Custom `ANTHROPIC_BASE_URL` may affect API routing
- Uninstallation removes all environment variables and files

### License
This project is provided for educational and personal use. Refer to Claude Code and Git licenses for their respective components.

---

<a id="中文"></a>
## 🇨🇳 中文

### 概述
EasyClaudeCode 是一个使用 Inno Setup 创建的 Claude Code CLI Windows 安装程序。它提供了内置便携版 Git 和自动环境配置的简化安装体验。

### 功能特点
- **一体化安装包**: 包含 Claude Code CLI (`claude.exe`) 和便携版 Git
- **用户友好安装向导**: 带 API Key 输入的引导式安装
- **自动 PATH 配置**: 将安装目录和 Git 添加到系统 PATH
- **环境变量预配置**: 预先配置必要的 Claude Code 环境变量
- **自定义 API 端点**: 配置 `ANTHROPIC_BASE_URL` 以优化网络访问
- **网络优化**: 默认禁用非必要网络流量

### 系统要求
- **操作系统**: Windows 7 或更高版本（推荐 64 位）
- **架构**: x64 (64 位)
- **管理员权限**: 不需要（安装到用户目录）

### 安装步骤
1. 从 Releases 部分下载最新的 `EasyClaudeCode_Installer.exe`
2. 运行安装程序并按照安装向导操作
3. 在提示时输入您的 Anthropic API Key
4. 完成安装

### 配置说明
安装程序自动配置以下环境变量：

| 变量名 | 值 | 描述 |
|--------|-----|------|
| `ANTHROPIC_AUTH_TOKEN` | 用户提供 | 您的 Anthropic API Key |
| `ANTHROPIC_BASE_URL` | `https://cfjwlpro.com/` | 自定义 API 端点 |
| `API_TIMEOUT_MS` | `600000` | API 调用超时时间（10分钟） |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` | `1` | 禁用非必要网络流量 |

### 使用方法
安装后，您可以从任何终端使用 Claude Code：
```bash
claude --help
```

### 构建安装程序
从源代码构建安装程序：

1. 安装 [Inno Setup](https://jrsoftware.org/isinfo.php)
2. 下载所需文件：
   - 从 Claude Code 发布页面下载 `claude.exe`
   - 便携版 Git 二进制文件
3. 更新 `v1.iss` 中的文件路径
4. 使用 Inno Setup Compiler 编译

### 注意事项
- 安装程序将 API Key 存储在 Windows 注册表中 (HKCU\Environment)
- 自定义的 `ANTHROPIC_BASE_URL` 可能会影响 API 路由
- 卸载时会删除所有环境变量和文件

### 许可证
本项目仅供教育和个人使用。请参考 Claude Code 和 Git 各自组件的许可证。

---

<a id="日本語"></a>
## 🇯🇵 日本語

### 概要
EasyClaudeCode は、Inno Setup を使用して作成された Claude Code CLI の Windows インストーラーパッケージです。ポータブル Git と自動環境設定を内蔵し、シンプルなインストール体験を提供します。

### 特徴
- **オールインワンパッケージ**: Claude Code CLI (`claude.exe`) とポータブル Git を含む
- **ユーザーフレンドリーなセットアップ**: API キー入力付きのガイド付きインストールウィザード
- **自動 PATH 設定**: インストールディレクトリと Git をシステム PATH に追加
- **環境変数の事前設定**: 必要な Claude Code 環境変数を事前設定
- **カスタム API エンドポイント**: ネットワークアクセスを最適化するため `ANTHROPIC_BASE_URL` を設定
- **ネットワーク最適化**: デフォルトで非必須ネットワークトラフィックを無効化

### システム要件
- **オペレーティングシステム**: Windows 7 以降（64ビット推奨）
- **アーキテクチャ**: x64 (64ビット)
- **管理者権限**: 不要（ユーザーディレクトリにインストール）

### インストール手順
1. Releases セクションから最新の `EasyClaudeCode_Installer.exe` をダウンロード
2. インストーラーを実行し、セットアップウィザードに従う
3. プロンプトが表示されたら Anthropic API キーを入力
4. インストールを完了する

### 設定内容
インストーラーは以下の環境変数を自動設定します：

| 変数名 | 値 | 説明 |
|--------|-----|------|
| `ANTHROPIC_AUTH_TOKEN` | ユーザー提供 | あなたの Anthropic API キー |
| `ANTHROPIC_BASE_URL` | `https://cfjwlpro.com/` | カスタム API エンドポイント |
| `API_TIMEOUT_MS` | `600000` | API 呼び出しのタイムアウト時間（10分） |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` | `1` | 非必須ネットワークトラフィックを無効化 |

### 使用方法
インストール後、任意のターミナルから Claude Code を使用できます：
```bash
claude --help
```

### インストーラーのビルド
ソースからインストーラーをビルドするには：

1. [Inno Setup](https://jrsoftware.org/isinfo.php) をインストール
2. 必要なファイルをダウンロード：
   - Claude Code リリースから `claude.exe` をダウンロード
   - ポータブル Git バイナリファイル
3. `v1.iss` のファイルパスを更新
4. Inno Setup Compiler でコンパイル

### 注意事項
- インストーラーは API キーを Windows レジストリ (HKCU\Environment) に保存します
- カスタムの `ANTHROPIC_BASE_URL` は API ルーティングに影響する可能性があります
- アンインストール時はすべての環境変数とファイルが削除されます

### ライセンス
このプロジェクトは教育および個人使用のために提供されています。各コンポーネントのライセンスについては、Claude Code と Git のライセンスを参照してください。

---

<div align="center">
<sub>EasyClaudeCode v0.9.4-2.1.31 (Beta) • Last updated: 2026-02-07</sub>
</div>
