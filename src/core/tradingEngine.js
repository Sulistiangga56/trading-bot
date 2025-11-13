// src/core/tradingEngine.js
import { getSignal } from './signalEngine.js';
import { decideTrade } from './decisionEngine.js';
import { getLastPrice, calcSLTP } from './riskControl.js';
import { executeTrade } from './executionEngine.js';
import { logSystem, logUserNotification } from './logger.js';
import { env } from '../config/env.js';

/**
 * Run one trading cycle.
 * config: { symbol, userId, capital }
 */
export async function runTradingCycle(config = {}) {
  const symbol = config.symbol || 'BTCUSDT';
  const userId = config.userId ?? 1;
  const capital = config.capital ?? 1000;

  try {
    // 1) Ambil sinyal (fetch candles + generate)
    const signalObj = await getSignal(symbol, '1m', 250); // 1m timeframe, 250 candles
    const signal = signalObj.signal ?? 'HOLD';

    // jika HOLD, cepat return
    if (signal === 'HOLD') {
      return {
        ok: true,
        signalObj: {
          signal: 'HOLD',
          meta: {
            lastClose: '-',
            lastSMA50: 0,
            lastRSI: 0,
            lastEMA20: 0,
            reasons: ['no_signal']
          }
        },
        execution: null
      };
    }

    // 2) Decide trade (pakai decisionEngine yang baca user_config)
    // decideTrade akan menghitung quantity berdasarkan balance yang kita kirim
    const balancePortfolio = capital;
    const order = await decideTrade(userId, signalObj, balancePortfolio);

    if (!order) {
      await logSystem('DecideTrade returned null', { symbol, signal });
      return { ok: false, error: 'no_order' };
    }

    // 3) Ambil harga terakhir & hitung SL/TP
    const entryPrice = await getLastPrice(symbol);
    const { stopLoss, takeProfit } = calcSLTP(entryPrice, order.side, order.stopLossPercent, order.takeProfitPercent);

    // 4) Eksekusi atau simulasi berdasarkan env.PAPER_TRADING
    if (env.PAPER_TRADING) {
      const execution = {
        side: order.side,
        symbol: order.symbol,
        quantity: order.quantity,
        entryPrice,
        stopLoss,
        takeProfit
      };

      const msg = `🧪 SIMULATED ${execution.side} ${execution.symbol} qty=${execution.quantity} @ ${execution.entryPrice.toFixed(2)} | SL=${execution.stopLoss.toFixed(2)} TP=${execution.takeProfit.toFixed(2)}`;

      await logSystem('Simulated Execution', { userId, symbol, order, entryPrice, stopLoss, takeProfit });
      await logUserNotification('Simulated Execution', { userId, symbol, order, entryPrice });

      return { ok: true, execution, message: msg };
    }

  } catch (err) {
    await logSystem('runTradingCycle error', { message: err.message, stack: err.stack });
    try { await logUserNotification('Trading Engine Error', { message: err.message }); } catch { }
    return { ok: false, error: err.message };
  }
}
