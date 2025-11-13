// src/services/notifier.js
import { sendTelegramMessage } from './telegramBot.js';
// import { sendWhatsAppMessage } from './whatsappBot.js';

export async function notify(channel, message) {
  try {
    if (channel === 'telegram') {
      await sendTelegramMessage(message);
    // } else if (channel === 'whatsapp') {
    //   await sendWhatsAppMessage(message);
    } else {
      console.warn('❌ Unknown notify channel:', channel);
    }
  } catch (err) {
    console.error('❌ Failed to send notification:', err.message);
  }
}

// Contoh fungsi helper untuk broadcast ke semua channel aktif
export async function notifyAll(message) {
  await Promise.all([
    sendTelegramMessage(message),
    // sendWhatsAppMessage(message)
  ]);
}
