```
bot-trading/
│
├── src/
│   ├── config/                  # Konfigurasi & koneksi
│   │   ├── db.js                # Koneksi MySQL
│   │   ├── binance.js           # Setup Binance API client
│   │   └── env.js               # Konfigurasi environment
│   │
│   ├── core/                    # Logika utama trading
│   │   ├── signalEngine.js      # Analisis indikator (MA, RSI, dll)
│   │   ├── decisionEngine.js    # Keputusan beli/jual
│   │   ├── riskControl.js       # Stop loss, take profit, cooldown
│   │   ├── executionEngine.js   # Eksekusi order ke Binance
│   │   └── logger.js            # Logging aktivitas ke DB/console
│   │
│   ├── services/                # Integrasi notifikasi
│   │   ├── telegramBot.js       # Handler notifikasi Telegram
│   │   ├── whatsappBot.js       # Handler notifikasi WhatsApp (Baileys)
│   │   └── notifier.js          # Fungsi umum kirim notifikasi
│   │
│   ├── jobs/                    # Scheduler & watcher
│   │   ├── priceWatcher.js      # Ambil harga real-time/websocket
│   │   └── tradeScheduler.js    # Cron job analisa & eksekusi
│   │
│   ├── utils/                   # Utilitas & helper
│   │   ├── indicators.js        # Hitung MA, RSI, Bollinger Band, dll
│   │   ├── math.js              # Kalkulasi risiko, lot size
│   │   └── helper.js            # Fungsi umum (timestamp, rounding, dll)
│   │
│   ├── models/                  # Model ORM
│   │   ├── TradeLog.js          # Simpan trade log
│   │   ├── UserConfig.js        # Pengaturan user (API key, risk ratio)
│   │   └── Position.js          # Posisi terbuka
│   │
│   ├── main.js                  # Entry point utama bot
│   └── test.js                  # Testing lokal
│
├── .env                         # API key Binance & DB credentials
├── package.json
├── package-lock.json
└── README.md
```
