// src/models/Position.js
import { db } from '../config/db.js';

export async function openPosition({ symbol, side, entry_price, quantity }) {
  const sql = `
    INSERT INTO positions (symbol, side, entry_price, quantity, opened_at, status)
    VALUES (?, ?, ?, ?, NOW(), 'OPEN')
  `;
  const [result] = await db.query(sql, [symbol, side, entry_price, quantity]);
  return result.insertId;
}

export async function closePosition(id, exit_price) {
  const sql = `
    UPDATE positions
    SET exit_price = ?, closed_at = NOW(), status = 'CLOSED'
    WHERE id = ?
  `;
  await db.query(sql, [exit_price, id]);
}

export async function getOpenPositions(symbol) {
  const [rows] = await db.query('SELECT * FROM positions WHERE symbol = ? AND status = "OPEN"', [symbol]);
  return rows;
}
