// src/core/riskControl.js
import { binance } from '../config/binance.js';

/**
 * Ambil harga pasar terakhir (mark/last price)
 * @param {string} symbol
 * @returns {Promise<number>}
 */
export async function getLastPrice(symbol = 'BTCUSDT') {
  const prices = await binance.prices();
  const p = prices[symbol];
  if (!p) throw new Error('Price not available for ' + symbol);
  return parseFloat(p);
}

/**
 * Calculate order size (example in base asset) given portfolio balance in quote currency (e.g. USDT)
 * - balancePortfolio: available quote currency (USDT)
 * - maxRiskPercent: percent of total portfolio to use for this trade (e.g. 5)
 * Returns quantity in base asset (e.g. BTC)
 */
export async function calculateOrderSize(symbol, balancePortfolio = 100, maxRiskPercent = 5) {
  // Example simplistic formula:
  // useAmount = balancePortfolio * (maxRiskPercent/100)
  const useAmount = (balancePortfolio * (maxRiskPercent / 100));
  const price = await getLastPrice(symbol); // USDT per base asset
  const qty = useAmount / price;

  // Round qty to safe precision: Binance requires certain step size.
  // For simplicity, round to 6 decimal places (you should adapt to symbol filters)
  return parseFloat(qty.toFixed(6));
}

/**
 * Calculate stop loss / take profit price based on entry price and percent
 */
export function calcSLTP(entryPrice, side, stopLossPercent = 3, takeProfitPercent = 7) {
  if (!entryPrice) throw new Error('entryPrice required');
  if (side === 'BUY') {
    const sl = entryPrice * (1 - stopLossPercent / 100);
    const tp = entryPrice * (1 + takeProfitPercent / 100);
    return { stopLoss: sl, takeProfit: tp };
  } else {
    // SELL (short): stop loss above entry, tp below
    const sl = entryPrice * (1 + stopLossPercent / 100);
    const tp = entryPrice * (1 - takeProfitPercent / 100);
    return { stopLoss: sl, takeProfit: tp };
  }
}
