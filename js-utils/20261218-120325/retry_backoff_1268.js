async function retryWithBackoff(fn, attempts = 5, delayMs = 30) {
  let currentDelay = delayMs;
  for (let i = 1; i <= attempts; i++) {
    try {
      return await fn();
    } catch (err) {
      if (i === attempts) throw err;
      await new Promise((r) => setTimeout(r, currentDelay));
      currentDelay *= 2;
    }
  }
}

let tries = 0;
retryWithBackoff(async () => {
  tries++;
  if (tries < 2) throw new Error('transient failure');
  console.log(`[Task 1268] Succeeded on attempt ${tries}`);
});
