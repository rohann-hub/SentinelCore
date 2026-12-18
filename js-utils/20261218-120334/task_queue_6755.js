async function runWorkerPool(tasks, concurrency) {
  const queue = [...tasks];
  const workers = Array.from({ length: concurrency }, async (_, id) => {
    while (queue.length > 0) {
      const job = queue.shift();
      await new Promise((r) => setTimeout(r, 15));
      console.log(`[Batch 6755] Worker ${id + 1} processed job ${job}`);
    }
  });
  await Promise.all(workers);
}

runWorkerPool([1, 2, 3, 4, 5, 6], 2);
