package main

import "fmt"

type Cache struct {
	store map[string]int
	order []string
	limit int
}

func (c *Cache) Put(k string, v int) {
	if _, exists := c.store[k]; !exists && len(c.order) >= c.limit {
		oldest := c.order[0]
		c.order = c.order[1:]
		delete(c.store, oldest)
	}
	c.store[k] = v
	c.order = append(c.order, k)
}

func main() {
	c := &Cache{store: make(map[string]int), limit: 2}
	c.Put("nodeA", 2973)
	c.Put("nodeB", 2973+1)
	c.Put("nodeC", 2973+2)
	fmt.Println("Evicted cache keys:", c.order)
}
