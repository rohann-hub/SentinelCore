use std::hash::{DefaultHasher, Hash, Hasher};

fn hash_payload(input: &str) -> u64 {
    let mut hasher = DefaultHasher::new();
    input.hash(&mut hasher);
    hasher.finish()
}

fn main() {
    let payload = format!("sentinel-rust-node-{}", 5373);
    println!("Digest: {:x}", hash_payload(&payload));
}
