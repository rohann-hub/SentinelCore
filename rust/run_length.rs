/// Encode consecutive equal bytes as (byte, run length) pairs.
pub fn run_length_encode(input: &[u8]) -> Vec<(u8, usize)> {
    let mut runs: Vec<(u8, usize)> = Vec::new();
    for &byte in input {
        if let Some((last, length)) = runs.last_mut() {
            if *last == byte {
                *length += 1;
                continue;
            }
        }
        runs.push((byte, 1));
    }
    runs
}

#[test]
fn groups_consecutive_bytes() {
    assert_eq!(run_length_encode(b"aaabbaca"), vec![
        (b'a', 3), (b'b', 2), (b'a', 1), (b'c', 1), (b'a', 1)
    ]);
    assert!(run_length_encode(b"").is_empty());
}
