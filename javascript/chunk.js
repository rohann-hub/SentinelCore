'use strict';

function chunk(items, size) {
  if (!Array.isArray(items)) throw new TypeError('Expected an array');
  if (!Number.isSafeInteger(size) || size < 1) {
    throw new RangeError('Chunk size must be a positive integer');
  }
  const result = [];
  for (let i = 0; i < items.length; i += size) {
    result.push(items.slice(i, i + size));
  }
  return result;
}

module.exports = { chunk };
