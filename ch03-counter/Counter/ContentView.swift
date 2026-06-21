//
//  ContentView.swift
//  Counter
//

import SwiftUI

@Observable
final class CounterModel {
    var count = 0

    func increment() {
        count += 1
    }
}

struct ContentView: View {
    @State private var model = CounterModel()

    var body: some View {
        VStack(spacing: 32) {
            Text("\(model.count)")
                .font(.system(size: 80, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("+1") {
                model.increment()
            }
            .font(.title)
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
