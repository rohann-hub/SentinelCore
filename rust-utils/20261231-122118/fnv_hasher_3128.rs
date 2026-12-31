use std::hash::{DefaultHasher, Hash, Hasher};

fn hash_payload(input: &str) -> u64 {
    let mut hasher = DefaultHasher::new();
    input.hash(&mut hasher);
    hasher.finish()
}

fn main() {
    let payload = format!("sentinel-rust-node-{}", 3128);
    println!("Digest: {:x}", hash_payload(&payload));
}
