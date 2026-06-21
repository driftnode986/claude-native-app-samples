//
//  ContentView.swift
//  QRCode
//

import SwiftUI
import CoreImage.CIFilterBuiltins

@Observable
final class QRModel {
    var text = "https://example.com"

    func makeImage() -> UIImage {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(text.utf8)

        guard let output = filter.outputImage else {
            return UIImage(systemName: "xmark.circle") ?? UIImage()
        }
        // 既定の出力は小さいので拡大する
        let scaled = output.transformed(by: CGAffineTransform(scaleX: 10, y: 10))
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else {
            return UIImage(systemName: "xmark.circle") ?? UIImage()
        }
        return UIImage(cgImage: cgImage)
    }
}

struct ContentView: View {
    @State private var model = QRModel()

    var body: some View {
        VStack(spacing: 24) {
            Image(uiImage: model.makeImage())
                .interpolation(.none)
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 220)

            TextField("URL や文字列を入力", text: $model.text)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
