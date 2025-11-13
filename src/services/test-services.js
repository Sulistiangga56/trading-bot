// src/test-services.js
// import { startWhatsAppBot, sendWhatsAppMessage } from './whatsappBot.js';
import { sendTelegramMessage } from './telegramBot.js';
import { notifyAll } from './notifier.js';

const test = async () => {
//   await startWhatsAppBot();

  await sendTelegramMessage('✅ Test dari bot trading via Telegram');
//   await sendWhatsAppMessage('✅ Test dari bot trading via WhatsApp');

  await notifyAll('📊 Bot Trading aktif dan siap jalan!');
};

test();
