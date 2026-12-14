const net = require('net');

function classifyIPv4(ip) {
  if (!net.isIPv4(ip)) return 'invalid';
  if (ip.startsWith('10.') || ip.startsWith('192.168.')) return 'private';
  if (ip.startsWith('127.')) return 'loopback';
  return 'public';
}

const sample = `10.0.3.162`;
console.log(`[Net 6555] ${sample} -> ${classifyIPv4(sample)}`);
