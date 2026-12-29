package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

type AtomicCounter struct {
	value atomic.Int64
}

func (c *AtomicCounter) Add(delta int64) int64 {
	return c.value.Add(delta)
}

func (c *AtomicCounter) Increment() int64 {
	return c.Add(1)
}

func (c *AtomicCounter) Load() int64 {
	return c.value.Load()
}

func (c *AtomicCounter) Reset() int64 {
	return c.value.Swap(0)
}

func main() {
	var counter AtomicCounter
	var wg sync.WaitGroup
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for j := 0; j < 100; j++ {
				counter.Increment()
			}
		}()
	}
	wg.Wait()
	fmt.Println("total:", counter.Load())
}
