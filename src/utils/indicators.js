// src/utils/indicators.js

/**
 * Hitung Moving Average (MA)
 * @param {number[]} data - deret harga
 * @param {number} period - periode MA
 */
export function movingAverage(data, period = 14) {
  if (data.length < period) return null;
  const slice = data.slice(-period);
  const sum = slice.reduce((a, b) => a + b, 0);
  return sum / period;
}

/**
 * Hitung RSI (Relative Strength Index)
 * @param {number[]} prices - deret harga penutupan
 * @param {number} period - default 14
 */
export function rsi(prices, period = 14) {
  if (prices.length < period + 1) return null;

  let gains = 0, losses = 0;
  for (let i = prices.length - period; i < prices.length; i++) {
    const diff = prices[i] - prices[i - 1];
    if (diff >= 0) gains += diff;
    else losses -= diff;
  }

  const avgGain = gains / period;
  const avgLoss = losses / period;

  if (avgLoss === 0) return 100;
  const rs = avgGain / avgLoss;
  return 100 - (100 / (1 + rs));
}

/**
 * Hitung Bollinger Bands
 * @param {number[]} prices
 * @param {number} period
 * @param {number} multiplier
 */
export function bollingerBands(prices, period = 20, multiplier = 2) {
  if (prices.length < period) return null;

  const slice = prices.slice(-period);
  const mean = slice.reduce((a, b) => a + b, 0) / period;
  const variance = slice.reduce((a, b) => a + Math.pow(b - mean, 2), 0) / period;
  const stdDev = Math.sqrt(variance);

  return {
    upper: mean + stdDev * multiplier,
    middle: mean,
    lower: mean - stdDev * multiplier
  };
}
