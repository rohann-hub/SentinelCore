use std::{collections::HashMap, hash::Hash, time::{Duration, Instant}};

/// In-memory cache whose entries expire after a configured time-to-live.
pub struct TtlCache<K, V> {
    entries: HashMap<K, (V, Instant)>,
    ttl: Duration,
}

impl<K: Eq + Hash, V> TtlCache<K, V> {
    pub fn new(ttl: Duration) -> Self {
        Self { entries: HashMap::new(), ttl }
    }

    pub fn insert(&mut self, key: K, value: V) {
        self.entries.insert(key, (value, Instant::now() + self.ttl));
    }

    pub fn get(&mut self, key: &K) -> Option<&V> {
        let expired = self.entries.get(key)
            .map(|(_, expires_at)| Instant::now() >= *expires_at)
            .unwrap_or(false);
        if expired { self.entries.remove(key); }
        self.entries.get(key).map(|(value, _)| value)
    }

    pub fn remove(&mut self, key: &K) -> Option<V> {
        self.entries.remove(key).map(|(value, _)| value)
    }

    pub fn len(&self) -> usize { self.entries.len() }

    pub fn is_empty(&self) -> bool { self.entries.is_empty() }

    pub fn purge_expired(&mut self) {
        let now = Instant::now();
        self.entries.retain(|_, (_, expires_at)| now < *expires_at);
    }
}
