use std::sync::{mpsc, Arc, Mutex};
use std::thread;

fn main() {
    let (tx, rx) = mpsc::channel::<usize>();
    let rx = Arc::new(Mutex::new(rx));
    let mut handles = Vec::new();

    for id in 1..=3 {
        let rx_clone = Arc::clone(&rx);
        handles.push(thread::spawn(move || {
            while let Ok(job) = rx_clone.lock().unwrap().recv() {
                println!("[Batch 1658] Worker {} processed job {}", id, job);
            }
        }));
    }

    for job in 1..=6 {
        tx.send(job).unwrap();
    }
    drop(tx);

    for h in handles {
        h.join().unwrap();
    }
}
