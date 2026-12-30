use std::time::{Duration, Instant};

/// A simple token-bucket rate limiter.
pub struct TokenBucket {
    capacity: f64,
    tokens: f64,
    tokens_per_second: f64,
    last_refill: Instant,
}

impl TokenBucket {
    pub fn new(capacity: u32, tokens_per_second: f64) -> Self {
        assert!(capacity > 0, "capacity must be positive");
        assert!(tokens_per_second.is_finite() && tokens_per_second > 0.0,
            "refill rate must be finite and positive");
        Self {
            capacity: capacity as f64,
            tokens: capacity as f64,
            tokens_per_second,
            last_refill: Instant::now(),
        }
    }

    fn refill(&mut self, now: Instant) {
        let elapsed = now.saturating_duration_since(self.last_refill).as_secs_f64();
        self.tokens = (self.tokens + elapsed * self.tokens_per_second).min(self.capacity);
        self.last_refill = now;
    }

    pub fn try_acquire(&mut self) -> bool {
        self.try_acquire_at(Instant::now())
    }

    pub fn try_acquire_at(&mut self, now: Instant) -> bool {
        self.refill(now);
        if self.tokens < 1.0 { return false; }
        self.tokens -= 1.0;
        true
    }

    pub fn available_tokens(&mut self) -> u32 {
        self.refill(Instant::now());
        self.tokens.floor() as u32
    }

    pub fn refill_interval(&self) -> Duration {
        Duration::from_secs_f64(1.0 / self.tokens_per_second)
    }
}
