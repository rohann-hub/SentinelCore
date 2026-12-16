class Semaphore {
  constructor(max) {
    this.max = max;
    this.active = 0;
    this.queue = [];
  }

  acquire() {
    if (this.active < this.max) {
      this.active++;
      return Promise.resolve();
    }
    return new Promise((resolve) => this.queue.push(resolve));
  }

  release() {
    this.active--;
    if (this.queue.length > 0) {
      this.active++;
      const next = this.queue.shift();
      next();
    }
  }
}

(async () => {
  const sem = new Semaphore(3);
  await Promise.all(
    [1, 2, 3, 4, 5].map(async (task) => {
      await sem.acquire();
      await new Promise((r) => setTimeout(r, 20));
      console.log(`[Sem 4122] Completed bounded task ${task}`);
      sem.release();
    })
  );
})();
