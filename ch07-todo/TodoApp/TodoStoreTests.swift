//
//  TodoStoreTests.swift
//  TodoApp
//
//  第7章で扱う Swift Testing のテスト例。
//  Xcode の Test ターゲットに入れて実行する。
//

import Testing
@testable import TodoApp

struct TodoStoreTests {
    @Test func 追加すると件数が1増える() {
        let store = TodoStore()
        store.add(title: "牛乳を買う")
        #expect(store.items.count == 1)
    }

    @Test func 最初の項目を取り出せる() throws {
        let store = TodoStore()
        store.add(title: "牛乳を買う")
        let first = try #require(store.items.first)
        #expect(first.title == "牛乳を買う")
    }

    @Test func toggleで完了状態が反転する() throws {
        let store = TodoStore()
        store.add(title: "牛乳を買う")
        let item = try #require(store.items.first)
        store.toggle(item)
        #expect(store.items.first?.isDone == true)
    }
}
