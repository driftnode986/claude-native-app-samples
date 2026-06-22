//
//  ContentView.swift
//  WeatherCard
//

import SwiftUI

@Observable
final class WeatherModel {
    var city = "Tokyo"
    var temperature = 23
    var condition = "晴れ"
    var symbol = "sun.max.fill"
    var time = "14:05"
}

struct WeatherCard: View {
    let model: WeatherModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(model.city)
                    .font(.title2).bold()
                Spacer()
                Text(model.time)
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }

            HStack(alignment: .center, spacing: 20) {
                Image(systemName: model.symbol)
                    .font(.system(size: 56))
                    .foregroundStyle(.yellow)
                VStack(alignment: .leading) {
                    Text("\(model.temperature)°")
                        .font(.system(size: 52, weight: .bold))
                    Text(model.condition)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(24)
        .frame(width: 300)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(radius: 12)
    }
}

struct ContentView: View {
    @State private var model = WeatherModel()

    // 起動引数 LAYOUT_BROKEN で「手計算 offset の崩れ」を再現する。
    private var isBroken: Bool {
        ProcessInfo.processInfo.arguments.contains("LAYOUT_BROKEN")
    }

    var body: some View {
        if isBroken {
            // 第6章 6-5: GeometryReader + offset の手計算（崩れる）。
            // 左上を原点に、画面幅から逆算した x を手で足すと、
            // 特定サイズ以外ではカードが右端を突き抜けて枠からはみ出す。
            GeometryReader { geo in
                WeatherCard(model: model)
                    .offset(x: geo.size.width - 180, y: 120)
            }
        } else {
            // 第6章 6-6: VStack + Spacer + frame の宣言的レイアウト（崩れない）
            VStack {
                Spacer()
                WeatherCard(model: model)
                    .frame(maxWidth: .infinity)
                    .padding()
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
