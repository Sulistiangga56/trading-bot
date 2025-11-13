// src/test-utils.js
import { movingAverage, rsi, bollingerBands } from './indicators.js';
import { calculatePositionSize } from './math.js';
import { logWithTime } from './helper.js';

const prices = [
  100,102,101,103,104,105,106,104,107,108,110,
  111,109,112,113,114,115,116,117,118,119,120
];


logWithTime(`MA(5): ${movingAverage(prices, 5)}`);
logWithTime(`RSI(14): ${rsi(prices, 14)}`);
logWithTime(`Bollinger: ${JSON.stringify(bollingerBands(prices))}`);
logWithTime(`Position Size: ${calculatePositionSize(1000, 2, 1)} USDT`);
