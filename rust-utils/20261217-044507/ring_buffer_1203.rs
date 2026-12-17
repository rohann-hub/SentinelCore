use std::collections::VecDeque;

struct RingBuffer<T> {
    buf: VecDeque<T>,
    cap: usize,
}

impl<T> RingBuffer<T> {
    fn new(cap: usize) -> Self {
        Self { buf: VecDeque::with_capacity(cap), cap }
    }

    fn push(&mut self, item: T) {
        if self.buf.len() == self.cap {
            self.buf.pop_front();
        }
        self.buf.push_back(item);
    }
}

fn main() {
    let mut rb = RingBuffer::new(5);
    for i in 1..=(5 + 2) {
        rb.push(i * 10);
    }
    println!("[Ring 1203] State: {:?}", rb.buf);
}
