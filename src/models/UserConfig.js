// src/models/UserConfig.js
import { db } from '../config/db.js';

export async function getUserConfig(user_id = 1) {
  const [rows] = await db.query('SELECT * FROM user_config WHERE user_id = ?', [user_id]);
  return rows[0] || null;
}

export async function updateUserConfig(user_id, updates) {
  const fields = Object.keys(updates).map(k => `${k} = ?`).join(', ');
  const values = Object.values(updates);
  await db.query(`UPDATE user_config SET ${fields} WHERE user_id = ?`, [...values, user_id]);
}
