import Binance from 'node-binance-api';
import dotenv from 'dotenv';

dotenv.config();

const binance = new Binance().options({
  APIKEY: process.env.BINANCE_API_KEY,
  APISECRET: process.env.BINANCE_API_SECRET,
  base: 'https://api.binance.me', // 🔁 gunakan mirror Singapore
  family: 4, // hindari masalah IPv6 di Node 20+
});

try {
  const prices = await binance.prices();
  console.log('✅ Binance mirror OK! Contoh harga BTCUSDT:', prices.BTCUSDT);
} catch (err) {
  console.error('❌ Masih gagal konek:', err.message);
}
