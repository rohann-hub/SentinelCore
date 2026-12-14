/// Count occurrences of each byte in a buffer.
pub fn histogram(input: &[u8]) -> [usize; 256] {
    let mut counts = [0; 256];
    for &byte in input {
        counts[usize::from(byte)] += 1;
    }
    counts
}

#[test]
fn counts_repeated_bytes() {
    let counts = histogram(b"aba");
    assert_eq!(counts[usize::from(b'a')], 2);
    assert_eq!(counts[usize::from(b'b')], 1);
    assert_eq!(counts.iter().sum::<usize>(), 3);
}
