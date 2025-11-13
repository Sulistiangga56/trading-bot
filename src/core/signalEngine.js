// src/core/signalEngine.js
import { SMA, EMA, RSI, BollingerBands } from 'technicalindicators';
import { binance } from '../config/binance.js';

/**
 * Sanitasi dan validasi symbol
 */
export function sanitizeSymbol(symbol) {
  if (!symbol || typeof symbol !== 'string') {
    throw new Error(`Invalid symbol type: ${typeof symbol}`);
  }
  const clean = symbol.trim().toUpperCase();
  if (!/^[A-Z0-9_.-]{1,20}$/.test(clean)) {
    throw new Error(`Symbol format not allowed: ${clean}`);
  }
  return clean;
}

/**
 * Ambil candles dari Binance
 * @param {string} symbol 
 * @param {string} interval 
 * @param {number} limit 
 */
export async function fetchCandles(symbol = 'BTCUSDT', interval = '5m', limit = 500) {
  symbol = sanitizeSymbol(symbol);

  let raw;
  try {
    raw = await binance.candlesticks(symbol, interval, { limit });
  } catch (err) {
    console.error(`[signalEngine] fetchCandles error: ${err.message}`);
    throw err;
  }

  return raw.map(c => ({
    openTime: c.openTime ?? c[0],
    open: parseFloat(c.open ?? c[1]),
    high: parseFloat(c.high ?? c[2]),
    low: parseFloat(c.low ?? c[3]),
    close: parseFloat(c.close ?? c[4]),
    volume: parseFloat(c.volume ?? c[5]),
  }));
}

/**
 * Generate technical indicators dan ambil sinyal
 * @param {Array} candles 
 */
export function generateSignalFromCandles(candles) {
  if (!candles || candles.length < 50) {
    return { signal: 'HOLD', meta: { reason: 'not_enough_data' } };
  }

  const closes = candles.map(c => c.close).filter(c => !isNaN(c));
  if (closes.length < 50) {
    return { signal: 'HOLD', meta: { reason: 'insufficient_valid_closes' } };
  }

  // Hitung indikator
  const sma50 = SMA.calculate({ period: 50, values: closes });
  const sma200 = SMA.calculate({ period: 200, values: closes });
  const ema20 = EMA.calculate({ period: 20, values: closes });
  const rsi14 = RSI.calculate({ period: 14, values: closes });
  const bb = BollingerBands.calculate({ period: 20, values: closes, stdDev: 2 });

  const lastClose = closes[closes.length - 1];
  const lastSMA50 = sma50[sma50.length - 1] ?? null;
  const lastSMA200 = sma200[sma200.length - 1] ?? null;
  const lastEMA20 = ema20[ema20.length - 1] ?? null;
  const lastRSI = rsi14[rsi14.length - 1] ?? null;
  const lastBB = bb[bb.length - 1] ?? null;

  let signal = 'HOLD';
  let reasons = [];

  // Trend
  if (lastSMA50 !== null && lastSMA200 !== null) {
    if (lastSMA50 > lastSMA200) reasons.push('trend_up');
    else reasons.push('trend_down');
  }

  // RSI
  if (lastRSI !== null) {
    if (lastRSI < 30) reasons.push('rsi_oversold');
    if (lastRSI > 70) reasons.push('rsi_overbought');
  }

  // Price vs EMA20
  if (lastEMA20 !== null) {
    if (lastClose > lastEMA20) reasons.push('price_above_ema20');
    if (lastClose < lastEMA20) reasons.push('price_below_ema20');
  }

  // Bollinger
  if (lastBB) {
    if (lastClose > lastBB.upper) reasons.push('bb_upper_break');
    if (lastClose < lastBB.lower) reasons.push('bb_lower_break');
  }

  // Rules: BUY / SELL
  if (
    lastSMA50 !== null && lastSMA200 !== null &&
    lastSMA50 > lastSMA200 &&
    (lastRSI < 35 || (lastBB && lastClose < lastBB.lower) || lastClose > lastEMA20)
  ) {
    signal = 'BUY';
  }

  if (
    lastSMA50 !== null && lastSMA200 !== null &&
    lastSMA50 < lastSMA200 &&
    (lastRSI > 65 || (lastBB && lastClose > lastBB.upper) || lastClose < lastEMA20)
  ) {
    signal = 'SELL';
  }

  return {
    signal,
    meta: {
      lastClose,
      lastSMA50,
      lastSMA200,
      lastEMA20,
      lastRSI,
      lastBB,
      reasons,
      generatedAt: new Date().toISOString(),
    },
  };
}

/**
 * Fetch + generate signal
 */
export async function getSignal(symbol = 'BTCUSDT', interval = '5m', limit = 500) {
  symbol = sanitizeSymbol(symbol);
  const candles = await fetchCandles(symbol, interval, limit);
  return generateSignalFromCandles(candles);
}