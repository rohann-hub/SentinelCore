use std::{thread, time::Duration};

#[derive(Clone, Copy, Debug)]
pub struct RetryPolicy {
    pub max_attempts: usize,
    pub delay: Duration,
}

impl Default for RetryPolicy {
    fn default() -> Self {
        Self { max_attempts: 3, delay: Duration::from_millis(100) }
    }
}

/// Retries an operation until it succeeds or the attempt limit is reached.
pub fn retry<T, E, F>(policy: RetryPolicy, mut operation: F) -> Result<T, E>
where
    F: FnMut() -> Result<T, E>,
{
    let attempts = policy.max_attempts.max(1);
    for attempt in 0..attempts {
        match operation() {
            Ok(value) => return Ok(value),
            Err(error) if attempt + 1 == attempts => return Err(error),
            Err(_) => thread::sleep(policy.delay),
        }
    }
    unreachable!("at least one attempt is always made")
}
