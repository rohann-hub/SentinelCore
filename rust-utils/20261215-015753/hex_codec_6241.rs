fn encode_hex(bytes: &[u8]) -> String {
    bytes.iter().map(|b| format!("{:02x}", b)).collect()
}

fn decode_hex(hex: &str) -> Option<Vec<u8>> {
    (0..hex.len())
        .step_by(2)
        .map(|i| u8::from_str_radix(hex.get(i..i + 2)?, 16).ok())
        .collect()
}

fn main() {
    let raw = format!("SentinelCore-Rust-{}", 6241);
    let encoded = encode_hex(raw.as_bytes());
    let decoded = String::from_utf8(decode_hex(&encoded).unwrap()).unwrap();
    println!("Hex: {} | Decoded: {}", encoded, decoded);
}
