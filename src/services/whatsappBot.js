// src/services/whatsappBot.js
import makeWASocket, { useMultiFileAuthState, DisconnectReason } from '@whiskeysockets/baileys';
import pino from 'pino';

let sock = null;

export async function startWhatsAppBot() {
  const { state, saveCreds } = await useMultiFileAuthState('./auth');
  sock = makeWASocket({
    logger: pino({ level: 'silent' }),
    auth: state,
    printQRInTerminal: true, // tampilkan QR di terminal untuk login
  });

  sock.ev.on('creds.update', saveCreds);

  sock.ev.on('connection.update', (update) => {
    const { connection, lastDisconnect } = update;
    if (connection === 'close') {
      const reason = lastDisconnect?.error?.output?.statusCode;
      console.log('WA connection closed:', reason);
      setTimeout(startWhatsAppBot, 5000);
    } else if (connection === 'open') {
      console.log('✅ WhatsApp bot connected');
    }
  });
}

// Fungsi kirim pesan ke WA
export async function sendWhatsAppMessage(message, to = null) {
  if (!sock) {
    console.warn('⚠️ WhatsApp bot belum terhubung');
    return;
  }

  const jid = to || process.env.WHATSAPP_JID; // default penerima (contoh: 6281234567890@s.whatsapp.net)
  if (!jid) {
    console.warn('⚠️ Tidak ada nomor tujuan WhatsApp');
    return;
  }

  await sock.sendMessage(jid, { text: message });
}
