/// Decode ASCII hexadecimal pairs, rejecting malformed input.
pub fn decode_hex(input: &str) -> Option<Vec<u8>> {
    if input.len() % 2 != 0 { return None; }
    input.as_bytes().chunks_exact(2).map(|pair| {
        let high = char::from(pair[0]).to_digit(16)?;
        let low = char::from(pair[1]).to_digit(16)?;
        Some(((high << 4) | low) as u8)
    }).collect()
}
#[test]
fn decodes_and_rejects() {
    assert_eq!(decode_hex("00Af"), Some(vec![0, 175]));
    assert_eq!(decode_hex("zz"), None);
    assert_eq!(decode_hex("a"), None);
}
