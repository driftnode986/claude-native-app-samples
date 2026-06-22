//
//  ContentView.swift
//  TodoApp
//

import SwiftUI
import Observation

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone = false
}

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

struct ContentView: View {
    @State private var store = TodoStore()
    @State private var input = ""

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("やることを入力", text: $input)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("todo_input")
                    Button("追加") {
                        guard !input.isEmpty else { return }
                        store.add(title: input)
                        input = ""
                    }
                    .accessibilityIdentifier("add_button")
                }
                .padding()

                List(store.items) { item in
                    Button {
                        store.toggle(item)
                    } label: {
                        HStack {
                            Image(systemName: item.isDone
                                  ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(item.isDone ? .green : .secondary)
                            Text(item.title)
                                .strikethrough(item.isDone)
                                .foregroundStyle(item.isDone ? .secondary : .primary)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("やること")
        }
    }
}

#Preview {
    ContentView()
}
