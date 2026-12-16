use std::{cmp::Reverse, collections::BinaryHeap};

/// Return up to k largest values in descending order.
pub fn top_k<T: Ord + Copy>(values: &[T], k: usize) -> Vec<T> {
    if k == 0 { return Vec::new(); }
    let mut heap = BinaryHeap::new();
    for &value in values {
        if heap.len() < k {
            heap.push(Reverse(value));
        } else if let Some(&Reverse(minimum)) = heap.peek() {
            if value > minimum {
                heap.pop();
                heap.push(Reverse(value));
            }
        }
    }
    let mut result: Vec<T> = heap.into_iter().map(|Reverse(v)| v).collect();
    result.sort_unstable_by(|a, b| b.cmp(a));
    result
}
#[test]
fn selects_largest() {
    assert_eq!(top_k(&[3, 9, 1, 9, 4], 3), vec![9, 9, 4]);
    assert!(top_k(&[1], 0).is_empty());
}
