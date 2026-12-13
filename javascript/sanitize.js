'use strict';

function redact(record, fields = ['password', 'token', 'authorization', 'apikey', 'secret']) {
  const keys = new Set(fields.map(key => key.toLowerCase()));
  const seen = new WeakSet();
  function visit(value) {
    if (value === null || typeof value !== 'object') return value;
    if (seen.has(value)) return '[Repeated reference]';
    seen.add(value);
    if (Array.isArray(value)) return value.map(visit);
    return Object.fromEntries(Object.entries(value).map(([key, item]) =>
      [key, keys.has(key.toLowerCase()) ? '[REDACTED]' : visit(item)]));
  }
  return visit(record);
}
module.exports = { redact };
