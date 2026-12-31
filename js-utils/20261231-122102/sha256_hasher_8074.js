const crypto = require('crypto');

function hashPayload(input) {
  return crypto.createHash('sha256').update(input).digest('hex');
}

const payload = `sentinel-js-node-8074`;
console.log('SHA-256:', hashPayload(payload));
