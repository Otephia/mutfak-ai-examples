package com.mutfakai.example

import android.Manifest
import android.os.Bundle
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.view.setPadding
import com.mutfakai.sdk.core.MutfakAiConfig
import com.mutfakai.sdk.ui.MutfakAi

/**
 * Bilinçli olarak %100 XML/klasik View dünyasından bir host:
 * SDK'nın Compose'suz projelerde de tek satırla çalıştığını kanıtlar.
 * (Compose host örneği için README'deki MutfakAiChatScreen bölümüne bakın.)
 */
class MainActivity : ComponentActivity() {

    private lateinit var cartText: TextView

    private val chat = registerForActivityResult(MutfakAi.ChatContract()) { result ->
        result?.let {
            // Gerçek uygulamada burası: sepete ekleme servisinize iletin
            cartText.text = getString(
                R.string.cart_result, it.title, it.items.size, it.totalCost, it.currency)
        }
    }

    private val micPermission =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        if (BuildConfig.MUTFAK_API_KEY.isNotBlank()) {
            MutfakAi.init(
                MutfakAiConfig(
                    apiKey = BuildConfig.MUTFAK_API_KEY,
                    storeId = BuildConfig.MUTFAK_STORE_ID,
                )
            )
        }
        micPermission.launch(Manifest.permission.RECORD_AUDIO)

        cartText = TextView(this).apply { text = getString(R.string.cart_empty) }
        val button = Button(this).apply {
            text = getString(R.string.open_chat)
            setOnClickListener {
                if (MutfakAi.isInitialized()) chat.launch(Unit)
                else cartText.text = getString(R.string.missing_key)
            }
        }
        setContentView(LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(48)
            addView(button)
            addView(cartText)
        })
    }
}
