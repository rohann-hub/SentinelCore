use std::net::Ipv4Addr;

fn classify_ipv4(addr: &str) -> &'static str {
    match addr.parse::<Ipv4Addr>() {
        Ok(ip) if ip.is_private() => "private",
        Ok(ip) if ip.is_loopback() => "loopback",
        Ok(_) => "public",
        Err(_) => "invalid",
    }
}

fn main() {
    let sample = format!("10.0.2.{}", 135);
    println!("[Net 5578] {} -> {}", sample, classify_ipv4(&sample));
}
