-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 13, 2025 at 09:09 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tradingbot`
--

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint NOT NULL,
  `user_id` int DEFAULT NULL,
  `channel` enum('TELEGRAM','WHATSAPP','SYSTEM') COLLATE utf8mb4_unicode_ci DEFAULT 'SYSTEM',
  `message` text COLLATE utf8mb4_unicode_ci,
  `status` enum('SENT','FAILED') COLLATE utf8mb4_unicode_ci DEFAULT 'SENT',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `channel`, `message`, `status`, `created_at`) VALUES
(5, 1, 'SYSTEM', 'Test Notification User | Harga BTC: 101970.91', 'SENT', '2025-11-13 10:27:43'),
(6, NULL, 'SYSTEM', '[object Object]: Bot Started', 'SENT', '2025-11-13 11:01:17'),
(7, NULL, 'SYSTEM', '[object Object]: runTradingCycle error', 'SENT', '2025-11-13 11:01:17'),
(8, 1, 'SYSTEM', 'Trading Engine Error', 'SENT', '2025-11-13 11:01:17'),
(9, NULL, 'SYSTEM', '[object Object]: runTradingCycle error', 'SENT', '2025-11-13 11:01:23'),
(10, 1, 'SYSTEM', 'Trading Engine Error', 'SENT', '2025-11-13 11:01:23'),
(11, NULL, 'SYSTEM', '[object Object]: runTradingCycle error', 'SENT', '2025-11-13 11:01:28'),
(12, 1, 'SYSTEM', 'Trading Engine Error', 'SENT', '2025-11-13 11:01:28'),
(13, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:03:03.932Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:03:03'),
(14, NULL, 'SYSTEM', 'runTradingCycle error | {\"message\":\"{\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\",\"stack\":\"Error: {\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\\n    at Binance.reqHandler (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:399:27)\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async Binance.proxyRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:450:9)\\n    at async Binance.publicRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:495:21)\\n    at async Binance.publicSpotRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:646:16)\\n    at async Binance.candlesticks (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:3656:21)\\n    at async Binance.candles (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:3669:16)\\n    at async fetchCandles (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:15:15)\\n    at async getSignal (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:117:19)\\n    at async runTradingCycle (file:///D:/ANGGA/Project/bot-trading/src/core/tradingEngine.js:20:23)\"}', 'SENT', '2025-11-13 11:03:04'),
(15, NULL, 'SYSTEM', 'Trading Engine Error | {\"message\":\"{\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\"}', 'SENT', '2025-11-13 11:03:04'),
(16, NULL, 'SYSTEM', 'runTradingCycle error | {\"message\":\"{\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\",\"stack\":\"Error: {\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\\n    at Binance.reqHandler (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:399:27)\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async Binance.proxyRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:450:9)\\n    at async Binance.publicRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:495:21)\\n    at async Binance.publicSpotRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:646:16)\\n    at async Binance.candlesticks (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:3656:21)\\n    at async Binance.candles (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:3669:16)\\n    at async fetchCandles (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:15:15)\\n    at async getSignal (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:117:19)\\n    at async runTradingCycle (file:///D:/ANGGA/Project/bot-trading/src/core/tradingEngine.js:20:23)\"}', 'SENT', '2025-11-13 11:03:09'),
(17, NULL, 'SYSTEM', 'Trading Engine Error | {\"message\":\"{\\\"code\\\":-1100,\\\"msg\\\":\\\"Illegal characters found in parameter \'symbol\'; legal range is \'^[A-Z0-9-_.]{1,20}$\'.\\\"}\"}', 'SENT', '2025-11-13 11:03:09'),
(18, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:06:03.687Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:06:03'),
(19, NULL, 'SYSTEM', 'runTradingCycle error | {\"message\":\"Unknown column \'is_active\' in \'where clause\'\",\"stack\":\"Error: Unknown column \'is_active\' in \'where clause\'\\n    at PromisePool.query (D:\\\\ANGGA\\\\Project\\\\bot-trading\\\\node_modules\\\\mysql2\\\\lib\\\\promise\\\\pool.js:36:22)\\n    at getUserConfig (file:///D:/ANGGA/Project/bot-trading/src/core/decisionEngine.js:10:27)\\n    at decideTrade (file:///D:/ANGGA/Project/bot-trading/src/core/decisionEngine.js:22:24)\\n    at runTradingCycle (file:///D:/ANGGA/Project/bot-trading/src/core/tradingEngine.js:31:25)\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:36:24\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:7\"}', 'SENT', '2025-11-13 11:06:03'),
(20, NULL, 'SYSTEM', 'Trading Engine Error | {\"message\":\"Unknown column \'is_active\' in \'where clause\'\"}', 'SENT', '2025-11-13 11:06:04'),
(21, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:06:56.835Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:06:56'),
(22, NULL, 'SYSTEM', 'DecideTrade returned null | {\"symbol\":\"BTCUSDT\",\"signal\":\"BUY\"}', 'SENT', '2025-11-13 11:06:57'),
(23, NULL, 'SYSTEM', 'DecideTrade returned null | {\"symbol\":\"BTCUSDT\",\"signal\":\"BUY\"}', 'SENT', '2025-11-13 11:07:02'),
(24, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:10:14.890Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:10:14'),
(25, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:13:55.699Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 11:13:55'),
(26, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:21:02.273Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:21:02'),
(27, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001958,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:21:02.658Z\"},\"entryPrice\":102142.41,\"stopLoss\":99078.1377,\"takeProfit\":109292.37870000002}', 'SENT', '2025-11-13 11:21:02'),
(28, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001958,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:21:02.658Z\"},\"entryPrice\":102142.41}', 'SENT', '2025-11-13 11:21:02'),
(29, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001958,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:21:08.844Z\"},\"entryPrice\":102140.68,\"stopLoss\":99076.45959999999,\"takeProfit\":109290.5276}', 'SENT', '2025-11-13 11:21:08'),
(30, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001958,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:21:08.844Z\"},\"entryPrice\":102140.68}', 'SENT', '2025-11-13 11:21:08'),
(31, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:22:22.676Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:22:22'),
(32, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:22:23.279Z\"},\"entryPrice\":102286.08,\"stopLoss\":99217.4976,\"takeProfit\":109446.10560000001}', 'SENT', '2025-11-13 11:22:23'),
(33, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:22:23.279Z\"},\"entryPrice\":102286.08}', 'SENT', '2025-11-13 11:22:23'),
(34, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"signalObj is not defined\",\"stack\":\"ReferenceError: signalObj is not defined\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:17\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\"}', 'SENT', '2025-11-13 11:22:23'),
(35, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"signalObj is not defined\",\"stack\":\"ReferenceError: signalObj is not defined\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:17\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\",\"channel\":\"SYSTEM\"}', 'SENT', '2025-11-13 11:22:23'),
(36, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:24:13.260Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:24:13'),
(37, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001954,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:24:13.613Z\"},\"entryPrice\":102340.62,\"stopLoss\":99270.40139999999,\"takeProfit\":109504.46340000001}', 'SENT', '2025-11-13 11:24:13'),
(38, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001954,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:24:13.613Z\"},\"entryPrice\":102340.62}', 'SENT', '2025-11-13 11:24:13'),
(39, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"sendTelegramMessageSafe is not defined\",\"stack\":\"ReferenceError: sendTelegramMessageSafe is not defined\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:61:17\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\"}', 'SENT', '2025-11-13 11:24:13'),
(40, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"sendTelegramMessageSafe is not defined\",\"stack\":\"ReferenceError: sendTelegramMessageSafe is not defined\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:61:17\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\",\"channel\":\"SYSTEM\"}', 'SENT', '2025-11-13 11:24:13'),
(41, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T04:24:55.221Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 11:24:55'),
(42, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:24:56.241Z\"},\"entryPrice\":102307.25,\"stopLoss\":99238.0325,\"takeProfit\":109468.7575}', 'SENT', '2025-11-13 11:24:56'),
(43, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:24:56.241Z\"},\"entryPrice\":102307.25}', 'SENT', '2025-11-13 11:24:56'),
(44, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:25:03.110Z\"},\"entryPrice\":102294.66,\"stopLoss\":99225.8202,\"takeProfit\":109455.28620000002}', 'SENT', '2025-11-13 11:25:03'),
(45, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001955,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T04:25:03.110Z\"},\"entryPrice\":102294.66}', 'SENT', '2025-11-13 11:25:03'),
(46, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:40:37.347Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:40:37'),
(47, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:40:47.044Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:40:47'),
(48, NULL, 'SYSTEM', 'runTradingCycle error | {\"message\":\"fetch failed\",\"stack\":\"TypeError: fetch failed\\n    at node:internal/deps/undici/undici:13510:13\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async Binance.proxyRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:449:26)\\n    at async Binance.publicRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:495:21)\\n    at async Binance.publicSpotRequest (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:646:16)\\n    at async Binance.candlesticks (file:///D:/ANGGA/Project/bot-trading/node_modules/node-binance-api/dist/node-binance-api.js:3656:21)\\n    at async fetchCandles (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:30:11)\\n    at async getSignal (file:///D:/ANGGA/Project/bot-trading/src/core/signalEngine.js:138:19)\\n    at async runTradingCycle (file:///D:/ANGGA/Project/bot-trading/src/core/tradingEngine.js:20:23)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:36:32\"}', 'SENT', '2025-11-13 13:40:50'),
(49, NULL, 'SYSTEM', 'Trading Engine Error | {\"message\":\"fetch failed\"}', 'SENT', '2025-11-13 13:40:50'),
(50, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:43:06.061Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:43:06'),
(51, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001934,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:43:11.755Z\"},\"entryPrice\":103416.67,\"stopLoss\":100314.1699,\"takeProfit\":110655.83690000001}', 'SENT', '2025-11-13 13:43:11'),
(52, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001934,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:43:11.755Z\"},\"entryPrice\":103416.67}', 'SENT', '2025-11-13 13:43:11'),
(53, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:43:45.054Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:43:45'),
(54, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001933,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:43:45.390Z\"},\"entryPrice\":103449.99,\"stopLoss\":100346.4903,\"takeProfit\":110691.48930000002}', 'SENT', '2025-11-13 13:43:45'),
(55, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001933,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:43:45.390Z\"},\"entryPrice\":103449.99}', 'SENT', '2025-11-13 13:43:45'),
(56, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:45:26.726Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:45:26'),
(57, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:45:27.106Z\"},\"entryPrice\":103499.45,\"stopLoss\":100394.4665,\"takeProfit\":110744.4115}', 'SENT', '2025-11-13 13:45:27'),
(58, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:45:27.106Z\"},\"entryPrice\":103499.45}', 'SENT', '2025-11-13 13:45:27'),
(59, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:46:44.525Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:46:44'),
(60, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:46:44.842Z\"},\"entryPrice\":103542.47,\"stopLoss\":100436.19589999999,\"takeProfit\":110790.44290000001}', 'SENT', '2025-11-13 13:46:45'),
(61, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:46:44.842Z\"},\"entryPrice\":103542.47}', 'SENT', '2025-11-13 13:46:45'),
(62, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:46:51.294Z\"},\"entryPrice\":103523.11,\"stopLoss\":100417.4167,\"takeProfit\":110769.7277}', 'SENT', '2025-11-13 13:46:51'),
(63, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:46:51.294Z\"},\"entryPrice\":103523.11}', 'SENT', '2025-11-13 13:46:51'),
(64, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:51:34.730Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:51:34'),
(65, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:54:02.418Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:54:02'),
(66, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:54:03.069Z\"},\"entryPrice\":103534.48,\"stopLoss\":100428.44559999999,\"takeProfit\":110781.8936}', 'SENT', '2025-11-13 13:54:03'),
(67, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:54:03.069Z\"},\"entryPrice\":103534.48}', 'SENT', '2025-11-13 13:54:03'),
(68, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:54:08.935Z\"},\"entryPrice\":103519.98,\"stopLoss\":100414.38059999999,\"takeProfit\":110766.3786}', 'SENT', '2025-11-13 13:54:09'),
(69, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001932,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:54:08.935Z\"},\"entryPrice\":103519.98}', 'SENT', '2025-11-13 13:54:09'),
(70, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:56:33.048Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 13:56:33'),
(71, NULL, 'SYSTEM', 'Live Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001931,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:56:33.387Z\"}}', 'SENT', '2025-11-13 13:56:33'),
(72, NULL, 'SYSTEM', 'Live Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001931,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:56:39.229Z\"}}', 'SENT', '2025-11-13 13:56:39'),
(73, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T06:58:00.776Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 13:58:00'),
(74, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001931,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:58:01.194Z\"},\"entryPrice\":103583.98,\"stopLoss\":100476.46059999999,\"takeProfit\":110834.8586}', 'SENT', '2025-11-13 13:58:01'),
(75, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001931,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T06:58:01.194Z\"},\"entryPrice\":103583.98}', 'SENT', '2025-11-13 13:58:01'),
(76, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:01:02.778Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:01:02'),
(77, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:03.105Z\"},\"entryPrice\":103604.61,\"stopLoss\":100496.4717,\"takeProfit\":110856.9327}', 'SENT', '2025-11-13 14:01:03'),
(78, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:03.105Z\"},\"entryPrice\":103604.61}', 'SENT', '2025-11-13 14:01:03'),
(79, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:08.708Z\"},\"entryPrice\":103603.67,\"stopLoss\":100495.5599,\"takeProfit\":110855.9269}', 'SENT', '2025-11-13 14:01:08'),
(80, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:08.708Z\"},\"entryPrice\":103603.67}', 'SENT', '2025-11-13 14:01:08'),
(81, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:01:32.603Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:01:32'),
(82, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:32.901Z\"},\"entryPrice\":103611.52,\"stopLoss\":100503.1744,\"takeProfit\":110864.3264}', 'SENT', '2025-11-13 14:01:33'),
(83, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:32.901Z\"},\"entryPrice\":103611.52}', 'SENT', '2025-11-13 14:01:33'),
(84, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:01:54.051Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:01:54'),
(85, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:54.378Z\"},\"entryPrice\":103612.75,\"stopLoss\":100504.3675,\"takeProfit\":110865.6425}', 'SENT', '2025-11-13 14:01:54'),
(86, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.00193,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:01:54.378Z\"},\"entryPrice\":103612.75}', 'SENT', '2025-11-13 14:01:54'),
(87, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:02:02.920Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:02:02'),
(88, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:02:03.317Z\"},\"entryPrice\":103666.84,\"stopLoss\":100556.8348,\"takeProfit\":110923.5188}', 'SENT', '2025-11-13 14:02:03'),
(89, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:02:03.317Z\"},\"entryPrice\":103666.84}', 'SENT', '2025-11-13 14:02:03'),
(90, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:04:00.579Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:04:00'),
(91, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:04:00.930Z\"},\"entryPrice\":103719.38,\"stopLoss\":100607.7986,\"takeProfit\":110979.73660000002}', 'SENT', '2025-11-13 14:04:01'),
(92, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:04:00.930Z\"},\"entryPrice\":103719.38}', 'SENT', '2025-11-13 14:04:01'),
(93, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:04:06.536Z\"},\"entryPrice\":103715.08,\"stopLoss\":100603.62759999999,\"takeProfit\":110975.13560000001}', 'SENT', '2025-11-13 14:04:06'),
(94, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:04:06.536Z\"},\"entryPrice\":103715.08}', 'SENT', '2025-11-13 14:04:06'),
(95, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:06:26.669Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:06:26'),
(96, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:26.993Z\"},\"entryPrice\":103684.01,\"stopLoss\":100573.48969999999,\"takeProfit\":110941.8907}', 'SENT', '2025-11-13 14:06:27'),
(97, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:26.993Z\"},\"entryPrice\":103684.01}', 'SENT', '2025-11-13 14:06:27'),
(98, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:32.591Z\"},\"entryPrice\":103693.38,\"stopLoss\":100582.57860000001,\"takeProfit\":110951.91660000001}', 'SENT', '2025-11-13 14:06:32'),
(99, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001929,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:32.591Z\"},\"entryPrice\":103693.38}', 'SENT', '2025-11-13 14:06:32'),
(100, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:06:55.131Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:06:55'),
(101, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:55.485Z\"},\"entryPrice\":103729.39,\"stopLoss\":100617.5083,\"takeProfit\":110990.4473}', 'SENT', '2025-11-13 14:06:55'),
(102, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:06:55.485Z\"},\"entryPrice\":103729.39}', 'SENT', '2025-11-13 14:06:55'),
(103, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:07:44.190Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:07:44'),
(104, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:44.609Z\"},\"entryPrice\":103734.91,\"stopLoss\":100622.8627,\"takeProfit\":110996.3537}', 'SENT', '2025-11-13 14:07:44'),
(105, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:44.609Z\"},\"entryPrice\":103734.91}', 'SENT', '2025-11-13 14:07:44'),
(106, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:50.329Z\"},\"entryPrice\":103745.56,\"stopLoss\":100633.1932,\"takeProfit\":111007.7492}', 'SENT', '2025-11-13 14:07:50'),
(107, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:50.329Z\"},\"entryPrice\":103745.56}', 'SENT', '2025-11-13 14:07:50'),
(108, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:56.476Z\"},\"entryPrice\":103745.56,\"stopLoss\":100633.1932,\"takeProfit\":111007.7492}', 'SENT', '2025-11-13 14:07:56'),
(109, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:07:56.476Z\"},\"entryPrice\":103745.56}', 'SENT', '2025-11-13 14:07:56'),
(110, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:08:23.110Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:08:23'),
(111, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:08:23.457Z\"},\"entryPrice\":103745.29,\"stopLoss\":100632.9313,\"takeProfit\":111007.4603}', 'SENT', '2025-11-13 14:08:23'),
(112, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:08:23.457Z\"},\"entryPrice\":103745.29}', 'SENT', '2025-11-13 14:08:23'),
(113, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:10:04.174Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 14:10:04'),
(114, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\"}', 'SENT', '2025-11-13 14:10:04'),
(115, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\",\"channel\":\"SYSTEM\"}', 'SENT', '2025-11-13 14:10:04'),
(116, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:10:26.962Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 14:10:26'),
(117, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\"}', 'SENT', '2025-11-13 14:10:27'),
(118, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\",\"channel\":\"SYSTEM\"}', 'SENT', '2025-11-13 14:10:27'),
(119, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:11:13.613Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 14:11:13'),
(120, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\"}', 'SENT', '2025-11-13 14:11:14'),
(121, NULL, 'SYSTEM', 'Trading Cycle error | {\"message\":\"Cannot read properties of undefined (reading \'signalObj\')\",\"stack\":\"TypeError: Cannot read properties of undefined (reading \'signalObj\')\\n    at file:///D:/ANGGA/Project/bot-trading/src/main.js:39:42\\n    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)\\n    at async safeExecute (file:///D:/ANGGA/Project/bot-trading/src/core/errorHandler.js:11:12)\\n    at async file:///D:/ANGGA/Project/bot-trading/src/main.js:35:13\",\"channel\":\"SYSTEM\"}', 'SENT', '2025-11-13 14:11:14'),
(122, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:11:54.451Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 14:11:54'),
(123, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:12:10.692Z\",\"mode\":\"LIVE\"}', 'SENT', '2025-11-13 14:12:10'),
(124, NULL, 'SYSTEM', 'Bot Started | {\"startedAt\":\"2025-11-13T07:12:25.805Z\",\"mode\":\"PAPER\"}', 'SENT', '2025-11-13 14:12:25'),
(125, NULL, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:12:26.175Z\"},\"entryPrice\":103744.01,\"stopLoss\":100631.68969999999,\"takeProfit\":111006.0907}', 'SENT', '2025-11-13 14:12:26'),
(126, 1, 'SYSTEM', 'Simulated Execution | {\"userId\":1,\"symbol\":\"BTCUSDT\",\"order\":{\"userId\":1,\"symbol\":\"BTCUSDT\",\"side\":\"BUY\",\"quantity\":0.001928,\"stopLossPercent\":3,\"takeProfitPercent\":7,\"reason\":[\"trend_up\",\"price_above_ema20\"],\"generatedAt\":\"2025-11-13T07:12:26.175Z\"},\"entryPrice\":103744.01}', 'SENT', '2025-11-13 14:12:26');

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int NOT NULL,
  `symbol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `side` enum('BUY','SELL') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entry_price` decimal(18,8) DEFAULT NULL,
  `exit_price` decimal(18,8) DEFAULT NULL,
  `quantity` decimal(18,8) DEFAULT NULL,
  `status` enum('OPEN','CLOSED') COLLATE utf8mb4_unicode_ci DEFAULT 'OPEN',
  `opened_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `symbol`, `side`, `entry_price`, `exit_price`, `quantity`, `status`, `opened_at`, `closed_at`) VALUES
(1, 'BTCUSDT', 'BUY', 68000.00000000, 69000.00000000, 0.01000000, 'CLOSED', '2025-11-13 09:58:39', '2025-11-13 09:58:39');

-- --------------------------------------------------------

--
-- Table structure for table `trade_logs`
--

CREATE TABLE `trade_logs` (
  `id` int NOT NULL,
  `symbol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `side` enum('BUY','SELL','error') COLLATE utf8mb4_unicode_ci DEFAULT 'BUY',
  `price` decimal(18,8) DEFAULT NULL,
  `quantity` decimal(18,8) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trade_logs`
--

INSERT INTO `trade_logs` (`id`, `symbol`, `side`, `price`, `quantity`, `status`, `message`, `created_at`) VALUES
(1, 'BTCUSDT', 'BUY', 68000.00000000, 0.01000000, 'success', 'Test log entry', '2025-11-13 09:58:39');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `binance_api_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `binance_api_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `binance_api_key`, `binance_api_secret`, `created_at`) VALUES
(1, 'goldenlionx7_bot', NULL, NULL, '2025-11-13 10:27:36');

-- --------------------------------------------------------

--
-- Table structure for table `user_config`
--

CREATE TABLE `user_config` (
  `user_id` int NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symbol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'BTCUSDT',
  `risk_per_trade` decimal(5,2) DEFAULT '1.00',
  `balance` decimal(18,2) DEFAULT '1000.00',
  `use_stop_loss` tinyint(1) DEFAULT '1',
  `stop_loss_pct` decimal(5,2) DEFAULT '2.00',
  `take_profit_pct` decimal(5,2) DEFAULT '5.00',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_config`
--

INSERT INTO `user_config` (`user_id`, `name`, `symbol`, `risk_per_trade`, `balance`, `use_stop_loss`, `stop_loss_pct`, `take_profit_pct`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'BTCUSDT', 2.00, 10000.00, 1, 3.00, 7.00, '2025-11-13 11:17:26', '2025-11-13 11:17:26'),
(2, 'Paper Trader', 'ETHUSDT', 1.00, 5000.00, 1, 2.00, 5.00, '2025-11-13 11:17:26', '2025-11-13 11:17:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trade_logs`
--
ALTER TABLE `trade_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_config`
--
ALTER TABLE `user_config`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `trade_logs`
--
ALTER TABLE `trade_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_config`
--
ALTER TABLE `user_config`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
