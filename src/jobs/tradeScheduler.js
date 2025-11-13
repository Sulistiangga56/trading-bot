// src/jobs/tradeScheduler.js
import cron from 'node-cron';
import { runSignalEngine } from '../core/signalEngine.js';
import { runDecisionEngine } from '../core/decisionEngine.js';
import { executeTrade } from '../core/executionEngine.js';
import { applyRiskControl } from '../core/riskControl.js';
import { logger } from '../core/logger.js';
import { notify } from '../services/notifier.js';

// Jalankan setiap 1 menit
export function startTradeScheduler() {
  cron.schedule('* * * * *', async () => {
    console.log('⏰ [Scheduler] Running trading cycle...');

    try {
      const signal = await runSignalEngine(); // hasil analisis indikator
      const decision = await runDecisionEngine(signal); // keputusan buy/sell/hold
      const riskChecked = await applyRiskControl(decision); // validasi SL/TP
      const result = await executeTrade(riskChecked); // eksekusi order

      logger('trade', result.message);
      await notify(`[BOT] ${result.message}`);
    } catch (err) {
      console.error('❌ [Scheduler] Error:', err.message);
      await notify(`[BOT ERROR] ${err.message}`);
    }
  });

  console.log('✅ Trade Scheduler started (every 1 min)');
}
