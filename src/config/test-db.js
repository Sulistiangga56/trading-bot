import { db } from './db.js';

try {
  const [rows] = await db.query('SELECT NOW() AS time');
  console.log('✅ Koneksi DB berhasil:', rows[0].time);
} catch (err) {
  console.error('❌ Gagal konek DB:', err.message);
}
