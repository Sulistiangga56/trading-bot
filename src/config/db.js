// src/config/db.js
import mysql from 'mysql2/promise';
import { env } from './env.js';

// Buat pool koneksi MySQL
export const db = await mysql.createPool({
  host: env.DB_HOST,
  user: env.DB_USER,
  password: env.DB_PASS,
  database: env.DB_NAME,
  port: env.DB_PORT || 3306,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});

// Tes koneksi awal
try {
  const [rows] = await db.query('SELECT NOW() AS `current_time`');
  console.log(`✅ Database connected: ${env.DB_NAME} (Server Time: ${rows[0].current_time})`);
} catch (err) {
  console.error('❌ Database connection failed:', err.message);
  process.exit(1);
}

