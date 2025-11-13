// src/test.js
import './config/env.js';
import { db } from './config/db.js';
import { binance } from './config/binance.js';
import { movingAverage, rsi, bollingerBands } from './utils/indicators.js';
import { sendTelegramMessage } from './services/telegramBot.js';
import { logSystem, logUserNotification } from './core/logger.js';

(async () => {
  console.log('🧪 Running full system test...');

  try {
    // ✅ Test koneksi database
    const [rows] = await db.query('SELECT NOW() AS now');
    console.log('✅ Database connected:', rows[0].now);

    // ✅ Test Binance (fetch price BTC/USDT)
    const ticker = await binance.prices('BTCUSDT');
    console.log('✅ Binance connected:', ticker);

    // ✅ Test indikator
    const sample = [100, 102, 105, 103, 107, 108, 110];
    console.log('MA(5):', movingAverage(sample, 5));
    console.log('RSI(5):', rsi(sample, 5));
    console.log('Bollinger:', bollingerBands(sample, 5));

    // ✅ Test Telegram Notif
    await sendTelegramMessage('✅ Test notifikasi dari bot berhasil!');

    // ✅ Test logging
    await logSystem('Test System', { btcPrice: ticker.BTCUSDT });
    await logUserNotification('Test Notification User', { btcPrice: ticker.BTCUSDT });

    console.log('🎉 Semua sistem berfungsi dengan baik!');
  } catch (err) {
    console.error('❌ Test gagal:', err.message);
    await sendTelegramMessage(`❌ Test gagal: ${err.message}`);
  } finally {
    process.exit(0);
  }
})();
