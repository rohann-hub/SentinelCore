use std::collections::VecDeque;
use std::num::NonZeroUsize;

pub struct MovingAverage {
    values: VecDeque<f64>,
    capacity: NonZeroUsize,
}

impl MovingAverage {
    pub fn new(capacity: NonZeroUsize) -> Self {
        Self { values: VecDeque::new(), capacity }
    }

    pub fn push(&mut self, value: f64) -> Option<f64> {
        if !value.is_finite() { return None; }
        if self.values.len() == self.capacity.get() {
            self.values.pop_front();
        }
        self.values.push_back(value);
        let n = self.values.len() as f64;
        Some(self.values.iter().map(|v| v / n).sum())
    }
}

#[test]
fn evicts_oldest() {
    let mut average = MovingAverage::new(NonZeroUsize::new(2).unwrap());
    assert_eq!(average.push(2.0), Some(2.0));
    assert_eq!(average.push(4.0), Some(3.0));
    assert_eq!(average.push(6.0), Some(5.0));
}
