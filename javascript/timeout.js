'use strict';

// Reject after the deadline; the underlying operation is not cancelled.
async function withTimeout(operation, timeoutMs) {
  if (typeof operation !== 'function') throw new TypeError('Expected a function');
  if (!Number.isFinite(timeoutMs) || timeoutMs <= 0 || timeoutMs > 2147483647) {
    throw new RangeError('Invalid timeout');
  }
  let timer;
  try {
    return await Promise.race([
      Promise.resolve().then(operation),
      new Promise((_, reject) => {
        timer = setTimeout(() => reject(new Error('Operation timed out')), timeoutMs);
      })
    ]);
  } finally {
    clearTimeout(timer);
  }
}
module.exports = { withTimeout };
