use std::thread;
use std::time::{Duration, Instant};

fn main() {
    let step = Duration::from_millis(185);
    let start = Instant::now();
    for req in 1..=4 {
        thread::sleep(step);
        println!("[Limiter 2797] Request {} allowed at {:?}", req, start.elapsed());
    }
}
