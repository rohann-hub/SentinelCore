#[derive(Default)]
pub struct Metrics {
    count: std::sync::atomic::AtomicU64,
}
impl Metrics {
    pub fn increment(&self) {
        self.count.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
    }
    pub fn count(&self) -> u64 {
        self.count.load(std::sync::atomic::Ordering::Relaxed)
    }
}
#[test]
fn counts_events() { let m = Metrics::default(); m.increment(); assert_eq!(m.count(), 1); }
