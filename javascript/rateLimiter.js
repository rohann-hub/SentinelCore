'use strict';

function createRateLimiter(limit, windowMs, now = Date.now) {
  if (!Number.isSafeInteger(limit) || limit < 1 || !Number.isFinite(windowMs) || windowMs <= 0) throw new RangeError('Invalid limit or window');
  const hits = [];
  return function allow() {
    const time = now();
    while (hits.length && hits[0] <= time - windowMs) hits.shift();
    if (hits.length >= limit) return false;
    hits.push(time);
    return true;
  };
}
module.exports = { createRateLimiter };
