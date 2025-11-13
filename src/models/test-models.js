import '../config/env.js';
import { createTradeLog } from './TradeLog.js';
import { getUserConfig } from './UserConfig.js';
import { openPosition, closePosition } from './Position.js';

const test = async () => {
  await createTradeLog({
    symbol: 'BTCUSDT',
    side: 'BUY',
    price: 68000,
    quantity: 0.01,
    status: 'success',
    message: 'Test log entry'
  });

  console.log('✅ Log berhasil disimpan');

  const config = await getUserConfig(1);
  console.log('User Config:', config);

  const posId = await openPosition({ symbol: 'BTCUSDT', side: 'BUY', entry_price: 68000, quantity: 0.01 });
  console.log('Opened Position ID:', posId);

  await closePosition(posId, 69000);
  console.log('✅ Position closed');
};

test();
