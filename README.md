# Claude Code で作る iOSアプリ ― サンプルコード

書籍**「Claude Code で作る iOSアプリ ― ターミナルで完結するネイティブ開発」**（牧野 誠 著）のサンプルコード集です。

各章で作る小さな実用アプリを、章ごとのディレクトリにまとめています。どれも商標フリー・SwiftUI・数十行で書ける最小構成です。

## 前提

- Xcode 26 系
- iOS 26 系のシミュレータ、または実機（iPhone）
- Swift 6.2 以降（`@Observable` / `@MainActor` デフォルトの世代）

本書はターミナル中心で開発を進めます。各章のディレクトリには、その章で作るアプリの完成コードと、コンソールからのビルド手順を README にまとめてあります。

## 章ごとのサンプル

本書で実際にアプリを作る章ごとに、完成コードをまとめています。

- [ch03-counter](ch03-counter/) ― カウンター（`@Observable` + `@State` の初出。コンソールからの初ビルド）
- [ch04-qrcode](ch04-qrcode/) ― QR コード生成（`CIFilter.qrCodeGenerator`。実機への署名・デプロイ）
- [ch06-weather-card](ch06-weather-card/) ― 天気カード（手計算レイアウトの崩れと、宣言的レイアウトへの直し。見た目検証）
- [ch07-todo](ch07-todo/) ― TODO（Swift Testing でのロジックテストと、要素ベースの UI 操作）
- [ch09-stopwatch](ch09-stopwatch/) ― ストップウォッチ（ハプティックで「人が判断する触感」を扱う）

## 使い方

各ディレクトリには、アプリのソース一式（`.swift` と `Assets.xcassets`）が入っています。`.xcodeproj` は含めていません。手元で動かすときは、Xcode で新規 App プロジェクトを作り、生成された `ContentView.swift` などを各ディレクトリのファイルで置き換えるのが簡単です。本書ではこの作成からビルドまでをコンソールで進めます。

**新規プロジェクトの名前は、各章のアプリ名（`Counter` / `QRCode` / `WeatherCard` / `TodoApp` / `Stopwatch`）に合わせてください。** プロジェクト名がそのまま scheme 名になるため、各章 README の `xcodebuild -scheme <名前>` をそのまま使えます。

ビルドはコンソールから `xcodebuild` で行います。たとえば ch03 なら、シミュレータの UDID を確認してから次のように進めます。

```bash
xcrun simctl list devices available   # 使うシミュレータの UDID を控える
cd ch03-counter
xcodebuild -scheme Counter \
  -destination 'platform=iOS Simulator,id=<SIM_ID>' \
  build
```

`<SIM_ID>` の代わりに `name=iPhone 17` のように機種名でも指定できます。詳しい手順は各章の README と本書本文を参照してください。

## ライセンス

サンプルコードは学習用途で自由に利用できます。
