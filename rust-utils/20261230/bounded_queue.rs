use std::collections::VecDeque;

/// FIFO queue that rejects new items when its fixed capacity is reached.
pub struct BoundedQueue<T> {
    items: VecDeque<T>,
    capacity: usize,
}

impl<T> BoundedQueue<T> {
    pub fn new(capacity: usize) -> Self {
        Self { items: VecDeque::with_capacity(capacity), capacity }
    }

    pub fn push(&mut self, item: T) -> Result<(), T> {
        if self.items.len() >= self.capacity { return Err(item); }
        self.items.push_back(item);
        Ok(())
    }

    pub fn pop(&mut self) -> Option<T> { self.items.pop_front() }

    pub fn front(&self) -> Option<&T> { self.items.front() }

    pub fn len(&self) -> usize { self.items.len() }

    pub fn capacity(&self) -> usize { self.capacity }

    pub fn is_empty(&self) -> bool { self.items.is_empty() }

    pub fn is_full(&self) -> bool { self.items.len() == self.capacity }

    pub fn clear(&mut self) { self.items.clear(); }
}
