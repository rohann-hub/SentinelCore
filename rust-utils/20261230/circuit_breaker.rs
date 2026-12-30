use std::time::{Duration, Instant};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CircuitState { Closed, Open, HalfOpen }

/// Small circuit breaker. Call record_success/record_failure after each operation.
pub struct CircuitBreaker {
    failure_threshold: u32,
    failures: u32,
    reset_after: Duration,
    opened_at: Option<Instant>,
    state: CircuitState,
}

impl CircuitBreaker {
    pub fn new(failure_threshold: u32, reset_after: Duration) -> Self {
        assert!(failure_threshold > 0, "failure threshold must be positive");
        Self {
            failure_threshold, failures: 0, reset_after,
            opened_at: None, state: CircuitState::Closed,
        }
    }

    pub fn state(&mut self) -> CircuitState {
        if self.state == CircuitState::Open
            && self.opened_at.map(|at| at.elapsed() >= self.reset_after).unwrap_or(false)
        {
            self.state = CircuitState::HalfOpen;
        }
        self.state
    }

    pub fn allow_request(&mut self) -> bool {
        self.state() != CircuitState::Open
    }

    pub fn record_success(&mut self) {
        self.failures = 0;
        self.opened_at = None;
        self.state = CircuitState::Closed;
    }

    pub fn record_failure(&mut self) {
        self.failures = self.failures.saturating_add(1);
        if self.state == CircuitState::HalfOpen || self.failures >= self.failure_threshold {
            self.state = CircuitState::Open;
            self.opened_at = Some(Instant::now());
        }
    }

    pub fn failure_count(&self) -> u32 { self.failures }
}
