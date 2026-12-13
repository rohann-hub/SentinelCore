/// FNV-1a checksum for non-adversarial data; not cryptographic.
pub fn checksum(bytes: &[u8]) -> u64 {
    bytes.iter().fold(0xcbf29ce484222325, |hash, byte| {
        (hash ^ u64::from(*byte)).wrapping_mul(0x100000001b3)
    })
}
#[test]
fn empty_checksum() { assert_eq!(checksum(b""), 0xcbf29ce484222325); }
