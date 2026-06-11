import SwiftUI
import MutfakAiCore
import MutfakAiUI

struct ContentView: View {
    @State private var showChat = false
    @State private var cartSummary = "Sepet boş — asistandan menü seçin."

    var body: some View {
        VStack(spacing: 20) {
            Button("Şef ile konuş") {
                if MutfakAi.isInitialized {
                    showChat = true
                } else {
                    cartSummary = "Secrets.plist içine MUTFAK_API_KEY ekleyin (panelden mk_test_sdk_… üretin)."
                }
            }
            .buttonStyle(.borderedProminent)

            Text(cartSummary).font(.footnote).multilineTextAlignment(.center)
        }
        .padding()
        .fullScreenCover(isPresented: $showChat) {
            MutfakAiChatView(
                onResult: { result in
                    // Gerçek uygulamada: sepete ekleme servisinize iletin
                    cartSummary = "\(result.title)\n\(result.items.count) kalem · " +
                        String(format: "%.2f %@", result.totalCost, result.currency)
                    showChat = false
                },
                onClose: { showChat = false }
            )
        }
    }
}
