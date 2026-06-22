# 第3章 ― カウンター

コンソールからビルドする最初のアプリです。中央に数字、その下に `+1` ボタンが並び、ボタンを押すたびに数字が増えます。状態管理は `@Observable` と `@State` を使います。

![カウンターアプリをシミュレータで起動した画面](screenshot.png)

## 構成

```text
ch03-counter/
├── README.md
├── screenshot.png
└── Counter/
    ├── CounterApp.swift    アプリの入り口（@main）
    ├── ContentView.swift   カウンターの画面と状態
    └── Assets.xcassets/
```

## コードの要点

状態は `@Observable` を付けたクラスで持ち、画面は `@State` でそのインスタンスを保持します。`count` が変わると、それを表示している `Text` が自動で更新されます。

```swift
@Observable
final class CounterModel {
    var count = 0

    func increment() {
        count += 1
    }
}

struct ContentView: View {
    @State private var model = CounterModel()
    // ...
}
```

`ObservableObject` / `@StateObject` は使いません。これらは過去の入門書で標準だった書き方で、現在の新規開発では `@Observable` と `@State` を選びます。

## ビルドと起動

ここでは、`Counter` という名前で新規プロジェクトを作り、ソースをこのディレクトリのファイルで置き換えた状態を前提にします（プロジェクト名 `Counter` がそのまま scheme 名になります）。

シミュレータの UDID を確認します。

```bash
xcrun simctl list devices available
```

scheme を確認します。

```bash
xcodebuild -list -project Counter.xcodeproj
```

シミュレータ向けにビルドします（`<SIM_ID>` は上で控えた UDID）。`-derivedDataPath ./build` を付けると、出力先が分かりやすくなります。

```bash
xcodebuild -scheme Counter \
  -destination 'platform=iOS Simulator,id=<SIM_ID>' \
  -derivedDataPath ./build \
  build
```

`** BUILD SUCCEEDED **` が出たら、`.app` をインストールして起動します。

```bash
xcrun simctl boot <SIM_ID>
xcrun simctl install <SIM_ID> \
  ./build/Build/Products/Debug-iphonesimulator/Counter.app
xcrun simctl launch <SIM_ID> com.example.counter
```

Bundle ID（`com.example.counter` の部分）は、自分のプロジェクトに合わせて読み替えてください。

## もう一歩

同じ骨格で割り勘電卓を作れます。`count` を「金額・人数・1人あたりの額」に増やし、入力を `@State` でバインドして結果を `Text` に表示するだけです。状態の持ち方とビルドの回し方は、このカウンターと同じです。
