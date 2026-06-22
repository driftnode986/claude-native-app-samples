# Claude Code で作る iOSアプリ ― サンプルコード

書籍**「Claude Code で作る iOSアプリ ― ターミナルで完結するネイティブ開発」**（牧野 誠 著）のサンプルコード集です。

各章で作る小さな実用アプリを、章ごとのディレクトリにまとめています。どれも商標フリー・SwiftUI・数十行で書ける最小構成です。

## 前提

- Xcode 26 系
- iOS 26 系のシミュレータ、または実機（iPhone）
- Swift 6.2 以降（`@Observable` / `@MainActor` デフォルトの世代）

本書はターミナル中心で開発を進めます。各章のディレクトリには、その章で作るアプリの完成コードと、コンソールからのビルド手順を README にまとめてあります。

## 章ごとのサンプル

- [ch03-counter](ch03-counter/) ― カウンター（`@Observable` + `@State` の初出。コンソールからの初ビルド）
- [ch04-qrcode](ch04-qrcode/) ― QR コード生成（`CIFilter.qrCodeGenerator`。実機への署名・デプロイ）
- [ch06-weather-card](ch06-weather-card/) ― 天気カード（手計算レイアウトの崩れと、宣言的レイアウトへの直し。見た目検証）

> 以降の章のサンプルは、本書の執筆に合わせて順次追加します。

## 使い方

各章のディレクトリに移動し、README の手順に従って `xcodebuild` でビルドします。たとえば ch03 なら、シミュレータの UDID を確認してから次のように進めます。

```bash
xcrun simctl list devices available   # 使うシミュレータの UDID を控える
cd ch03-counter
xcodebuild -scheme Counter \
  -destination 'platform=iOS Simulator,id=<SIM_ID>' \
  build
```

詳しい手順は各章の README と本書本文を参照してください。

## ライセンス

サンプルコードは学習用途で自由に利用できます。
