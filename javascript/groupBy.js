'use strict';

// Group values by a caller-supplied key without modifying the input array.
function groupBy(items, keyOf) {
  if (!Array.isArray(items)) throw new TypeError('Expected an array');
  if (typeof keyOf !== 'function') throw new TypeError('Expected a key function');
  const groups = new Map();
  for (const item of items) {
    const key = keyOf(item);
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key).push(item);
  }
  return groups;
}

module.exports = { groupBy };
