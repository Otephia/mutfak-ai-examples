# mutfak-ai — Örnek Entegrasyonlar

[mutfak-ai](https://mutfak-ai.com): markanızın AI mutfak asistanı.
Müşteriniz evdeki malzemeleri yazar, söyler ya da fotoğraflar; asistan sohbet
eder; motor şube stoğunuza ve bütçeye kuruşuna kadar sadık menüler kurar,
sonucu sepetinize teslim eder.

Bu depo, SDK'ları **kullanan** açık örnekleri içerir. SDK'ların kendisi
sözleşmeli müşterilere dağıtılır: Android `maven.mutfak-ai.com`,
iOS XCFramework + SPM. Erişim için: https://mutfak-ai.com/docs

## Android (`android-example/`)

Bilinçli olarak %100 XML/klasik View host — Compose bilgisi gerektirmez
(Compose host'lar `MutfakAiChatScreen()` ile gömer):

```kotlin
MutfakAi.init(MutfakAiConfig(apiKey = BuildConfig.MUTFAK_API_KEY, storeId = "S1042"))

private val chat = registerForActivityResult(MutfakAi.ChatContract()) { result ->
    result?.let { sepeteEkle(it.items, it.totalCost) }
}
button.setOnClickListener { chat.launch(Unit) }
```

Kurulum: `settings.gradle.kts`'e depo + kimlik, `local.properties`'e
`mutfakai.apiKey=mk_test_sdk_…` (panelden ücretsiz test anahtarı üretin).

## iOS (`ios-example/`)

```swift
MutfakAi.initialize(MutfakAiConfig(apiKey: key, storeId: "S1042"))

.fullScreenCover(isPresented: $show) {
    MutfakAiChatView(onResult: { sepeteEkle($0) }, onClose: { show = false })
}
```

Kurulum: Xcode'da yeni iOS App → SPM ile mutfak-ai paketini ekleyin →
bu klasördeki dosyaları kopyalayın → anahtar `Secrets.plist`'e.

## İlkeler (iki platformda da aynı)

- SDK'ya kullanıcı kimliği/oturum/ödeme girmez; tek çıktı `MenuSelectionResult`
  (SKU + adet + toplam) — sepet dönüşümü sizin uygulamanızda kalır.
- Fotoğraflar sunucuda yalnızca bellekte işlenir, saklanmaz (KVKK).
- İzinleri host bildirir; bildirilmeyen özelliğin butonu hiç çizilmez.
- Bütçe aşımı yoktur: motor bütçeye sığmayan menüyü uydurmak yerine dürüstçe
  reddeder ve en ekonomik gerçek alternatifleri getirir.
