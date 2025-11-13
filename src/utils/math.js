// src/utils/math.js

/**
 * Hitung ukuran posisi berdasarkan saldo dan risiko
 * @param {number} balance - total modal
 * @param {number} riskPercent - risiko per trade (%)
 * @param {number} stopLossPercent - jarak SL dari harga masuk (%)
 */
export function calculatePositionSize(balance, riskPercent, stopLossPercent) {
  const riskAmount = (balance * riskPercent) / 100;
  const positionSize = riskAmount / (stopLossPercent / 100);
  return positionSize;
}

/**
 * Hitung take profit price
 */
export function takeProfitPrice(entry, profitPct, side = 'BUY') {
  return side === 'BUY'
    ? entry * (1 + profitPct / 100)
    : entry * (1 - profitPct / 100);
}

/**
 * Hitung stop loss price
 */
export function stopLossPrice(entry, lossPct, side = 'BUY') {
  return side === 'BUY'
    ? entry * (1 - lossPct / 100)
    : entry * (1 + lossPct / 100);
}

/**
 * Pembulatan harga sesuai tick size
 */
export function roundToStep(value, step = 0.01) {
  return Math.round(value / step) * step;
}
