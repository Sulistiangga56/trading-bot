// src/jobs/priceWatcher.js
import WebSocket from 'ws';
import { notify } from '../services/notifier.js'; // buat kirim notifikasi ke Telegram/WA
import { logger } from '../core/logger.js';

// Symbol default, misalnya BTCUSDT
const SYMBOL = process.env.SYMBOL || 'BTCUSDT';

// Binance websocket endpoint
const wsEndpoint = `wss://stream.binance.com:9443/ws/${SYMBOL.toLowerCase()}@ticker`;

export function startPriceWatcher() {
  const ws = new WebSocket(wsEndpoint);

  ws.on('open', () => {
    console.log(`📡 Connected to Binance WebSocket for ${SYMBOL}`);
  });

  ws.on('message', (data) => {
    try {
      const json = JSON.parse(data);
      const price = parseFloat(json.c); // current price
      logger('price', `Harga ${SYMBOL}: ${price}`);
    } catch (err) {
      console.error('❌ Error parsing websocket data:', err.message);
    }
  });

  ws.on('close', () => {
    console.log('⚠️ WebSocket connection closed. Reconnecting in 5s...');
    setTimeout(startPriceWatcher, 5000);
  });

  ws.on('error', (err) => {
    console.error('❌ WebSocket error:', err.message);
  });
}
