class RingBuffer {
  constructor(capacity) {
    this.capacity = capacity;
    this.buffer = [];
  }

  push(item) {
    if (this.buffer.length >= this.capacity) {
      this.buffer.shift();
    }
    this.buffer.push(item);
  }
}

const rb = new RingBuffer(5);
for (let i = 1; i <= 5 + 2; i++) {
  rb.push(i * 10);
}
console.log(`[Ring 3017] State:`, rb.buffer);
