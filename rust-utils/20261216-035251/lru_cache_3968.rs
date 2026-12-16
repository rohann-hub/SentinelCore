use std::collections::{HashMap, VecDeque};

struct BoundedCache {
    map: HashMap<String, usize>,
    order: VecDeque<String>,
    limit: usize,
}

impl BoundedCache {
    fn put(&mut self, key: &str, val: usize) {
        if !self.map.contains_key(key) && self.order.len() >= self.limit {
            if let Some(oldest) = self.order.pop_front() {
                self.map.remove(&oldest);
            }
        }
        self.map.insert(key.to_string(), val);
        self.order.push_back(key.to_string());
    }
}

fn main() {
    let mut cache = BoundedCache { map: HashMap::new(), order: VecDeque::new(), limit: 2 };
    cache.put("nodeA", 3968);
    cache.put("nodeB", 3968 + 1);
    cache.put("nodeC", 3968 + 2);
    println!("Active cache keys: {:?}", cache.order);
}
