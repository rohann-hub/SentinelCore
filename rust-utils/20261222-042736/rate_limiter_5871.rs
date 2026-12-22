use std::thread;
use std::time::{Duration, Instant};

fn main() {
    let step = Duration::from_millis(199);
    let start = Instant::now();
    for req in 1..=4 {
        thread::sleep(step);
        println!("[Limiter 5871] Request {} allowed at {:?}", req, start.elapsed());
    }
}
