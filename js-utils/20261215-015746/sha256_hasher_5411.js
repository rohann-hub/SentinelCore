const crypto = require('crypto');

function hashPayload(input) {
  return crypto.createHash('sha256').update(input).digest('hex');
}

const payload = `sentinel-js-node-5411`;
console.log('SHA-256:', hashPayload(payload));
