'use strict';
const { createHash } = require('node:crypto');

function sha256(input) {
  if (typeof input !== 'string' && !Buffer.isBuffer(input)) throw new TypeError('Expected string or Buffer');
  return createHash('sha256').update(input).digest('hex');
}
module.exports = { sha256 };
