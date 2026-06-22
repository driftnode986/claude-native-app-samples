# 第7章 ― TODO（テストの自動化）

やることを入力して一覧に追加し、タップで完了に切り替える小さな TODO アプリです。この章の主題は、操作とテストの自動化です。ロジックは Swift Testing で、画面操作は要素ベース（accessibility id を名指し）でテストします。

![TODO アプリ](screenshot.png)

## 構成

```text
ch07-todo/
├── README.md
├── screenshot.png
└── TodoApp/
    ├── TodoApp.swift          アプリの入り口（@main）
    ├── ContentView.swift      画面・TodoItem・TodoStore
    ├── TodoStoreTests.swift   Swift Testing のテスト例
    └── Assets.xcassets/
```

## コードの要点

### ロジックを切り出してテストしやすくする

データと操作は `@Observable` の `TodoStore` に集めます。画面（`ContentView`）から切り離してあるので、画面を起動しなくてもロジックだけをテストできます。

```swift
@Observable
final class TodoStore {
    private(set) var items: [TodoItem] = []

    func add(title: String) {
        items.append(TodoItem(title: title))
    }

    func toggle(_ item: TodoItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id })
        else { return }
        items[index].isDone.toggle()
    }
}
```

### ボタンに名前を付ける（要素ベースのテスト用）

追加ボタンに `accessibilityIdentifier` で名前を付けておきます。要素ベースのテストは、画面の座標ではなくこの名前を頼りにボタンを探します。ボタンが画面のどこに動こうがサイズが変わろうが、名前が同じなら見つけられます。

```swift
Button("追加") {
    store.add(title: input)
    input = ""
}
.accessibilityIdentifier("add_button")
```

## テストを動かす

`TodoStoreTests.swift` は Swift Testing で書いています。`struct` にテストをまとめ、`@Test` を付けたメソッドが 1 件のテストです。`#expect` で結果を確かめ、`#require` は「ここで値が無ければ以降を続けない」という強い確認に使います。

```swift
import Testing
@testable import TodoApp

struct TodoStoreTests {
    @Test func 追加すると件数が1増える() {
        let store = TodoStore()
        store.add(title: "牛乳を買う")
        #expect(store.items.count == 1)
    }
}
```

`#require` を使った例（値が無ければ以降を続けない確認）も `TodoStoreTests.swift` に入れてあります。テストファイルは、新規プロジェクトの Test ターゲットに追加してください。

Xcode の Test ナビゲータ、またはコマンドから実行できます。

```bash
xcodebuild test -scheme TodoApp \
  -destination 'platform=iOS Simulator,name=iPhone 17'
```

## シミュレータで動かす

```bash
xcodebuild -scheme TodoApp \
  -destination 'platform=iOS Simulator,name=iPhone 17' build
```

入力欄にやることを打って「追加」を押すと一覧に並びます。行をタップすると完了（チェック）に切り替わります。要素ベースの UI テストでは、`add_button` のような名前で操作を組み立てます。詳しくは本書第7章を参照してください。
