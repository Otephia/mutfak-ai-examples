import SwiftUI
import MutfakAiCore
import MutfakAiUI

/// Örnek host uygulama.
///
/// Kurulum: Xcode'da yeni iOS App oluşturun, mutfak-ai paketini ekleyin,
/// bu klasördeki dosyaları kopyalayın. Anahtarı Secrets.plist'e koyun
/// (MUTFAK_API_KEY + MUTFAK_STORE_ID) — koda/repoya anahtar girmez.
/// Sesli giriş için Info.plist: NSMicrophoneUsageDescription +
/// NSSpeechRecognitionUsageDescription; kamera için NSCameraUsageDescription.
@main
struct ExampleApp: App {
    init() {
        if let key = Secrets.value("MUTFAK_API_KEY"), !key.isEmpty {
            MutfakAi.initialize(MutfakAiConfig(
                apiKey: key,
                storeId: Secrets.value("MUTFAK_STORE_ID") ?? "S1042"
            ))
        }
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

enum Secrets {
    static func value(_ key: String) -> String? {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
              let dict = NSDictionary(contentsOf: url) as? [String: Any]
        else { return nil }
        return dict[key] as? String
    }
}
