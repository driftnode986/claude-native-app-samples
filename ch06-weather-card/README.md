# 第6章 ― 天気カード（見た目の検証）

都市・気温・天気・時刻をカードで表示する小さなアプリです。情報を整えて見せるだけのアプリですが、まさにこういうアプリでこそレイアウトの崩れが起きます。この章の主題は、スクリーンショットを撮って AI に目視させ、崩れを直させる「見た目検証ループ」です。

![天気カード（宣言的レイアウト）](screenshot.png)

## 構成

```text
ch06-weather-card/
├── README.md
├── screenshot.png
└── WeatherCard/
    ├── WeatherCardApp.swift  アプリの入り口（@main）
    ├── ContentView.swift     カード本体と、崩れる／直す2つのレイアウト
    └── Assets.xcassets/
```

## コードの要点

天気の値は `@Observable` のモデルで持ちます。カード本体 `WeatherCard` は、座標を手計算せず `VStack`／`HStack`／`Spacer` の宣言的な組み合わせだけで並べ、`.background(.regularMaterial)` で背景を敷きます。`regularMaterial` はダーク／ライトの両モードに自動で追従するため、色を固定で指定する必要がありません。

```swift
VStack(alignment: .leading, spacing: 16) {
    HStack {
        Text(model.city).font(.title2).bold()
        Spacer()
        Text(model.time).foregroundStyle(.secondary)
    }
    // ...気温と天気...
}
.padding(24)
.frame(width: 300)
.background(.regularMaterial)
.clipShape(RoundedRectangle(cornerRadius: 24))
```

## 崩れる例と、直したあとを切り替える

`ContentView` は、起動引数 `LAYOUT_BROKEN` の有無で2つのレイアウトを切り替えます。本書の図6-2（崩れ）と図6-3（直したあと）は、この2状態を撮り分けたものです。

**崩れる例（本書 図6-2）** は、`GeometryReader` で画面サイズを取り、`offset` で座標を手計算します。特定の画面幅でしか正しくならず、別のサイズではカードが枠からはみ出します。

```swift
GeometryReader { geo in
    WeatherCard(model: model)
        .offset(x: geo.size.width - 180, y: 120)  // 手計算 → 崩れる
}
```

**直したあと（本書 図6-3）** は、手計算をやめて宣言的に書きます。画面サイズが変わっても崩れません。

```swift
VStack {
    Spacer()
    WeatherCard(model: model)
        .frame(maxWidth: .infinity)
        .padding()
    Spacer()
}
```

## シミュレータで動かして撮る

引数なしで起動すると、直したあとの宣言的レイアウト（中央寄せ）になります。

```bash
xcodebuild -scheme WeatherCard \
  -destination 'platform=iOS Simulator,name=iPhone 17' build
```

崩れる例を再現したいときは、起動時に `LAYOUT_BROKEN` を渡します。コマンドからは、起動時の引数として末尾に付けます。

```bash
xcrun simctl launch <SIM_ID> com.example.weathercard LAYOUT_BROKEN
```

Xcode から動かす場合は Scheme → Run → Arguments に `LAYOUT_BROKEN` を追加します。

ダーク／ライトの見え方を撮り比べるには、シミュレータの外観を切り替えます。

```bash
xcrun simctl ui <SIM_ID> appearance dark   # ダーク
xcrun simctl ui <SIM_ID> appearance light  # ライト
```

撮ったスクリーンショットをそのまま Claude Code に渡せば、崩れの指摘から宣言的な書き方への直しまでを任せられます。
