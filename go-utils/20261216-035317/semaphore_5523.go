package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	sem := make(chan struct{}, 2)
	var wg sync.WaitGroup
	for i := 1; i <= 5; i++ {
		wg.Add(1)
		go func(task int) {
			defer wg.Done()
			sem <- struct{}{}
			defer func() { <-sem }()
			time.Sleep(20 * time.Millisecond)
			fmt.Printf("[Sem 5523] Completed bounded task %d\n", task)
		}(i)
	}
	wg.Wait()
}
