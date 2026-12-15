use std::sync::mpsc::sync_channel;
use std::thread;

fn main() {
    let (tx, rx) = sync_channel::<usize>(3);
    let producer = thread::spawn(move || {
        for task in 1..=5 {
            tx.send(task).unwrap();
            println!("[Queue 3377] Enqueued task {}", task);
        }
    });

    for received in rx {
        println!("[Queue 3377] Consumed task {}", received);
    }
    producer.join().unwrap();
}
