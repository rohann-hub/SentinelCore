const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function runRateLimited(count, intervalMs) {
  for (let req = 1; req <= count; req++) {
    await sleep(intervalMs);
    console.log(`[Limiter 6324] Request ${req} allowed at ${new Date().toISOString()}`);
  }
}

runRateLimited(4, 101);
