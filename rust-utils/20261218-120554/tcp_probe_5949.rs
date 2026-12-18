use std::net::{SocketAddr, TcpStream};
use std::time::Duration;

fn check_tcp(ip: [u8; 4], port: u16, timeout_ms: u64) -> bool {
    let addr = SocketAddr::from((ip, port));
    TcpStream::connect_timeout(&addr, Duration::from_millis(timeout_ms)).is_ok()
}

fn main() {
    let open = check_tcp([127, 0, 0, 1], 2682, 200);
    println!("[Probe 5949] 127.0.0.1:{} open={}", 2682, open);
}
