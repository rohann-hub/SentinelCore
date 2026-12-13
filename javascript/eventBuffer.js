'use strict';

class EventBuffer {
  #items = [];
  #capacity;
  constructor(capacity = 100) {
    if (!Number.isSafeInteger(capacity) || capacity < 1) throw new RangeError('Invalid capacity');
    this.#capacity = capacity;
  }
  push(event) {
    if (this.#items.length === this.#capacity) this.#items.shift();
    this.#items.push(event);
  }
  drain() {
    const items = this.#items;
    this.#items = [];
    return items;
  }
  get size() { return this.#items.length; }
}
module.exports = { EventBuffer };
