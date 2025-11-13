import { binance } from '../config/binance.js';
import { db } from '../config/db.js';
import { notify } from '../services/notifier.js';

export async function executeTrade(symbol, side, quantity) {
  try {
    const order = await binance.order({
      symbol,
      side,
      type: 'MARKET',
      quantity,
    });
    await db.query('INSERT INTO trade_log (symbol, side, price, qty, time) VALUES (?, ?, ?, ?, ?)', [
      symbol, side, order.fills[0].price, quantity, new Date()
    ]);
    notify(`✅ ${side} ${symbol} @ ${order.fills[0].price}`);
  } catch (err) {
    console.error('Trade error:', err);
    notify(`❌ Gagal eksekusi ${side} ${symbol}: ${err.message}`);
  }
}
