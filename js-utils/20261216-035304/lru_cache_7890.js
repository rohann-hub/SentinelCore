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
cache.put('nodeA', 7890);
cache.put('nodeB', 7890 + 1);
cache.put('nodeC', 7890 + 2);
console.log('Active cache keys:', [...cache.store.keys()]);
