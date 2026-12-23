use std::thread;
use std::time::Duration;

fn retry_with_backoff<F>(attempts: usize, mut delay: Duration, mut op: F) -> Result<(), &'static str>
where
    F: FnMut() -> Result<(), &'static str>,
{
    for _ in 0..attempts {
        if op().is_ok() {
            return Ok(());
        }
        thread::sleep(delay);
        delay *= 2;
    }
    Err("max retry attempts exhausted")
}

fn main() {
    let mut tries = 0;
    let res = retry_with_backoff(5, Duration::from_millis(25), || {
        tries += 1;
        if tries < 2 {
            Err("transient failure")
        } else {
            println!("[Task 3351] Succeeded on attempt {}", tries);
            Ok(())
        }
    });
    if let Err(e) = res {
        println!("Failed: {}", e);
    }
}
