'use strict';
const { setTimeout: sleep } = require('node:timers/promises');

async function retry(operation, { attempts = 3, delayMs = 100 } = {}) {
  if (!Number.isSafeInteger(attempts) || attempts < 1 || !Number.isFinite(delayMs) || delayMs < 0 || delayMs > 2147483647) throw new RangeError('Invalid retry options');
  for (let i = 0; i < attempts; i++) {
    try { return await operation(); }
    catch (error) {
      if (i === attempts - 1) throw error;
      await sleep(delayMs);
    }
  }
}
module.exports = { retry };
