use std::{collections::HashMap, hash::Hash, time::{Duration, Instant}};

pub struct Cache<K, V> { entries: HashMap<K, (Instant, V)>, ttl: Duration }
impl<K: Eq + Hash, V> Cache<K, V> {
    pub fn new(ttl: Duration) -> Self { Self { entries: HashMap::new(), ttl } }
    pub fn insert(&mut self, key: K, value: V) {
        self.entries.retain(|_, (at, _)| at.elapsed() < self.ttl);
        self.entries.insert(key, (Instant::now(), value));
    }
    pub fn get(&self, key: &K) -> Option<&V> {
        self.entries.get(key).filter(|(at, _)| at.elapsed() < self.ttl).map(|(_, value)| value)
    }
}
#[test]
fn stores_value() { let mut c = Cache::new(Duration::from_secs(60)); c.insert("a", 1); assert_eq!(c.get(&"a"), Some(&1)); }
