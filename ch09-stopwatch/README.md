# 第9章 ― ストップウォッチ（触感と境界線）

0.01 秒きざみで時間を計るストップウォッチです。開始・停止・リセットができます。この章の主題は「AI に任せる所と人が判断する所の境界線」で、その一例として、ボタンの押し心地（触感＝ハプティック）を扱います。

![ストップウォッチ](screenshot.png)

## 構成

```text
ch09-stopwatch/
├── README.md
├── screenshot.png
└── Stopwatch/
    ├── StopwatchApp.swift   アプリの入り口（@main）
    ├── ContentView.swift    計測・表示・ハプティック
    └── Assets.xcassets/
```

## コードの要点

### 0.01 秒ごとに時間を進める

`Timer.publish` で 0.01 秒ごとに信号を出し、`onReceive` で受け取って、動作中だけ経過時間を足していきます。`Timer.publish().autoconnect()` は Combine の機能なので、`import Combine` が要ります。

```swift
import SwiftUI
import Combine

private let tick = Timer.publish(every: 0.01, on: .main, in: .common)
                        .autoconnect()
// ...
.onReceive(tick) { _ in
    if running { elapsed += 0.01 }
}
```

### 押し心地を足す（ハプティック）

ボタンを押したときの手応え（振動）を `sensoryFeedback` で付けます。ポイントは「いつ鳴らすか」の指定です。`trigger` に渡した値が変わった瞬間だけ鳴ります。

```swift
Button(running ? "停止" : "開始") {
    running.toggle()
}
// 開始・停止が切り替わった瞬間に振動
.sensoryFeedback(.impact, trigger: running)

Button("リセット") {
    running = false
    elapsed = 0
    resetCount += 1
}
// リセットした瞬間だけ振動
.sensoryFeedback(.selection, trigger: resetCount)
```

リセットの振動は、経過時間ではなく専用のカウンタ `resetCount` を `trigger` にしています。経過時間を `trigger` にすると、計測中に時間が変わるたびに鳴ってしまうためです。「どの瞬間に手応えを返すべきか」は数字を見ても分からない、人が決める領域です。これが本章でいう境界線の一例です。

## シミュレータで動かす

```bash
xcodebuild -scheme Stopwatch \
  -destination 'platform=iOS Simulator,name=iPhone 17' build
```

「開始」で計測が始まり、「停止」で止まり、「リセット」で 0 に戻ります。ハプティックの手応えはシミュレータでは再現されません。実機で開始・停止・リセットを押すと、振動の違いを体で確かめられます。詳しくは本書第9章を参照してください。
