//
//  ContentView.swift
//  Stopwatch
//

import SwiftUI
import Combine

struct ContentView: View {
    @State private var elapsed = 0.0
    @State private var running = false
    // リセットを押した回数。これが変わった瞬間だけ手応えを鳴らす
    @State private var resetCount = 0

    // 0.01 秒ごとに発火するタイマー
    private let tick = Timer.publish(every: 0.01, on: .main, in: .common)
                            .autoconnect()

    var body: some View {
        VStack(spacing: 32) {
            Text(String(format: "%.2f", elapsed))
                .font(.system(size: 64, weight: .light, design: .monospaced))

            HStack(spacing: 24) {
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
            }
            .buttonStyle(.borderedProminent)
        }
        .onReceive(tick) { _ in
            if running { elapsed += 0.01 }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
