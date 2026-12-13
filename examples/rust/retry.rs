use std::{num::NonZeroUsize, time::Duration};

/// Retry a caller-provided operation with a fixed delay.
pub fn retry<T, E>(attempts: NonZeroUsize, delay: Duration, mut run: impl FnMut() -> Result<T, E>) -> Result<T, E> {
    for _ in 1..attempts.get() {
        match run() { Ok(value) => return Ok(value), Err(_) => std::thread::sleep(delay) }
    }
    run()
}
#[test]
fn succeeds_on_retry() {
    let mut n = 0;
    let result = retry(NonZeroUsize::new(2).unwrap(), Duration::ZERO, || { n += 1; if n == 2 { Ok(n) } else { Err(()) } });
    assert_eq!(result, Ok(2));
}
