class BoundedCache {
  constructor(limit) {
    this.limit = limit;
    this.store = new Map();
  }

  put(key, value) {
    if (this.store.has(key)) {
      this.store.delete(key);
    } else if (this.store.size >= this.limit) {
      const oldestKey = this.store.keys().next().value;
      this.store.delete(oldestKey);
    }
    this.store.set(key, value);
  }
}

const cache = new BoundedCache(2);
cache.put('nodeA', 2564);
cache.put('nodeB', 2564 + 1);
cache.put('nodeC', 2564 + 2);
console.log('Active cache keys:', [...cache.store.keys()]);
