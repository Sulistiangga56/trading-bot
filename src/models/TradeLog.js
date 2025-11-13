// src/models/TradeLog.js
import { db } from '../config/db.js';

export async function createTradeLog({ symbol, side, price, quantity, status, message }) {
  const sql = `
    INSERT INTO trade_logs (symbol, side, price, quantity, status, message, created_at)
    VALUES (?, ?, ?, ?, ?, ?, NOW())
  `;
  const [result] = await db.query(sql, [symbol, side, price, quantity, status, message]);
  return result.insertId;
}

export async function getRecentTrades(limit = 20) {
  const [rows] = await db.query('SELECT * FROM trade_logs ORDER BY created_at DESC LIMIT ?', [limit]);
  return rows;
}

export async function logError(message) {
  await createTradeLog({
    symbol: 'N/A',
    side: 'error',
    price: 0,
    quantity: 0,
    status: 'failed',
    message,
  });
}
