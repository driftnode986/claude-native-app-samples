# 第4章 ― QR コード生成

入力した文字列（URL など）を、その場で QR コードに変換するアプリです。自分の iPhone（実機）に焼けば、画面の QR コードを別の端末で実際に読み取れます。署名の壁をコンソールから越えるのが、この章の主題です。

![QR コード生成アプリ](screenshot.png)

## 構成

```text
ch04-qrcode/
├── README.md
├── screenshot.png
└── QRCode/
    ├── QRCodeApp.swift     アプリの入り口（@main）
    ├── ContentView.swift   QR 生成の画面と状態
    └── Assets.xcassets/
```

## コードの要点

QR コードは、Apple 純正の Core Image にある `CIFilter.qrCodeGenerator()` で生成します。文字列を `Data` にして `message` に渡すと QR の画像が得られます。既定の出力は小さいので、拡大してから表示します。

```swift
import CoreImage.CIFilterBuiltins

let filter = CIFilter.qrCodeGenerator()
filter.message = Data(text.utf8)
let output = filter.outputImage?
    .transformed(by: CGAffineTransform(scaleX: 10, y: 10))
```

得られる `output` は `CIImage` で、そのままでは SwiftUI に表示できません。`CIContext` で `CGImage` に変換してから `Image` で表示します。

```swift
let context = CIContext()
if let cg = context.createCGImage(output, from: output.extent) {
    Image(decorative: cg, scale: 1)
}
```

状態は `@Observable` のモデルで持ち、`TextField` の入力を `@State` でバインドします。入力が変わると QR が作り直されます。

## 実機にビルドして焼く

実機の device id を取得します。

```bash
xcrun devicectl list devices
```

実機向けにビルドします。`-allowProvisioningUpdates` を付けると、プロビジョニングプロファイルが自動生成されます（GUI の署名ウィザードは不要）。

```bash
xcodebuild -scheme QRCode \
  -destination 'platform=iOS,id=<DEVICE_ID>' \
  -allowProvisioningUpdates -derivedDataPath ./build \
  build
```

実機に転送して起動します。

```bash
xcrun devicectl device install app --device <DEVICE_ID> \
  ./build/Build/Products/Debug-iphoneos/QRCode.app

xcrun devicectl device process launch --device <DEVICE_ID> \
  com.example.qrcode
```

起動が `CoreDeviceError 10002`（`Locked`）で失敗したら、iPhone のロックを解除してからもう一度起動します。これは人間にしかできない操作です。「信頼されていないデベロッパ」と警告されたら、設定アプリの「一般 > VPN とデバイス管理」で開発者を信頼します。

Bundle ID（`com.example.qrcode`）は自分のプロジェクトに合わせて読み替えてください。
