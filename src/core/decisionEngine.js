// src/core/decisionEngine.js
import { calculateOrderSize, calcSLTP } from './riskControl.js';
import { db } from '../config/db.js';

/**
 * Ambil user config dari DB
 * @param {number} userId
 */
export async function getUserConfig(userId) {
  const [rows] = await db.query(
    'SELECT * FROM user_config WHERE user_id = ? LIMIT 1',
    [userId]
  );
  return rows.length ? rows[0] : null;
}

/**
 * Decide whether to trade and return order parameters
 * @param {number} userId
 * @param {Object} signalObj { signal: 'BUY'|'SELL'|'HOLD', meta: {...} }
 * @returns {Object|null} order or null if no trade
 */
export async function decideTrade(userId, signalObj) {
  const config = await getUserConfig(userId);
  if (!config) return null;

  const signal = signalObj.signal;
  if (signal === 'HOLD') return null;

  // Determine side & symbol
  const side = signal === 'BUY' ? 'BUY' : 'SELL';
  const symbol = config.symbol || 'BTCUSDT';

  // Portfolio / balance
  const balancePortfolio = parseFloat(config.balance) || 100;

  // Risk per trade
  const maxRiskPercent = parseFloat(config.risk_per_trade) || 2;

  // Calculate quantity
  const quantity = await calculateOrderSize(symbol, balancePortfolio, maxRiskPercent);
  if (!quantity || quantity <= 0) return null;

  // Stop loss / take profit
  let stopLossPercent = 0;
  let takeProfitPercent = 0;
  if (config.use_stop_loss) {
    stopLossPercent = parseFloat(config.stop_loss_pct) || 3;
    takeProfitPercent = parseFloat(config.take_profit_pct) || 7;
  }

  // Build order object
  const order = {
    userId,
    symbol,
    side,
    quantity,
    stopLossPercent,
    takeProfitPercent,
    reason: signalObj.meta?.reasons || [],
    generatedAt: new Date().toISOString(),
  };

  return order;
}
