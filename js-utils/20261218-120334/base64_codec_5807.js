const raw = `SentinelCore-JS-5807`;
const encoded = Buffer.from(raw, 'utf8').toString('base64');
const decoded = Buffer.from(encoded, 'base64').toString('utf8');

console.log(`Encoded: ${encoded} | Decoded: ${decoded}`);
