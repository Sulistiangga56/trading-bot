// src/main.js
import './config/env.js';
import { db } from './config/db.js';
import { sendTelegramMessage, sendTelegramMessageSafe } from './services/telegramBot.js';
import { logSystem } from './core/logger.js';
import { runTradingCycle } from './core/tradingEngine.js';
import { safeExecute } from './core/errorHandler.js';
import { env } from './config/env.js';

console.log('🚀 Starting Trading Bot...');

(async () => {
    try {
        // Test DB connection
        const [rows] = await db.query('SELECT NOW() AS now');
        console.log(`✅ Database connected (${rows[0].now})`);

        // Notifikasi startup
        await sendTelegramMessage(`🤖 Bot trading telah aktif!\nMode: ${env.PAPER_TRADING ? 'PAPER' : 'LIVE'}`);
        await logSystem('Bot Started', { startedAt: new Date().toISOString(), mode: env.PAPER_TRADING ? 'PAPER' : 'LIVE' });

        // Config
        const config = {
            symbol: process.env.SYMBOL?.toUpperCase() || 'BTCUSDT',
            userId: Number(process.env.USER_ID || 1),
            capital: parseFloat(process.env.CAPITAL || '10000'),
            interval: Number(process.env.LOOP_INTERVAL_MS || 60000),
            paperTrading: env.PAPER_TRADING || false
        };

        console.log(`[info] running in ${config.paperTrading ? 'PAPER-TRADING' : 'LIVE'} mode. Interval: ${config.interval}ms`);

        // Main loop
        while (true) {
            await safeExecute('Trading Cycle', async () => {
                const result = await runTradingCycle(config);

                // Kirim notifikasi analisa/sinyal setiap loop
                const signalObj = result?.signalObj || {
                    signal: 'HOLD',
                    meta: {
                        lastClose: '-',
                        lastSMA50: 0,
                        lastRSI: 0,
                        lastEMA20: 0,
                        reasons: ['no_data']
                    }
                };

                if (signalObj) {
                    const reasons = signalObj.meta.reasons.join(', ');
                    const signalMsg = `
📊 Analisa ${config.symbol}
💰 Harga: ${signalObj.meta.lastClose ?? '-'}
📈 MA50: ${signalObj.meta.lastSMA50?.toFixed(2) ?? '-'}
📊 RSI14: ${signalObj.meta.lastRSI?.toFixed(2) ?? '-'}
📈 EMA20: ${signalObj.meta.lastEMA20?.toFixed(2) ?? '-'}
🟢 Sinyal: ${signalObj.signal ?? 'HOLD'}
🟡 Alasan: ${reasons || 'no_data'}
⏰ Waktu: ${new Date().toLocaleTimeString()}
`;
                    await sendTelegramMessageSafe(signalMsg);
                }

                if (result?.execution) {
                    const e = result.execution;
                    const execMsg = `
[EXECUTION] ${e.side} ${e.symbol}
💰 Entry: ${e.entryPrice.toFixed(2)}
⚠️ SL: ${e.stopLoss.toFixed(2)} | 🎯 TP: ${e.takeProfit.toFixed(2)}
`;
                    await sendTelegramMessageSafe(execMsg);
                }


            });

            console.log(`[${new Date().toISOString()}] 🔁 Cycle done. Waiting ${config.interval}ms`);
            await new Promise(res => setTimeout(res, config.interval));
        }

    } catch (err) {
        console.error('❌ Startup error:', err.message);
        try { await sendTelegramMessage(`❌ Gagal start bot: ${err.message}`); } catch { }
        process.exit(1);
    }
})();
