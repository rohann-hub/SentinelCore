package main

import (
	"context"
	"fmt"
	"sync"
)

type Job func(context.Context) error

type WorkerPool struct {
	workers int
}

func NewWorkerPool(workers int) (*WorkerPool, error) {
	if workers < 1 {
		return nil, fmt.Errorf("workers must be at least 1")
	}
	return &WorkerPool{workers: workers}, nil
}

func (p *WorkerPool) Run(ctx context.Context, jobs []Job) []error {
	type result struct {
		index int
		err   error
	}
	queue := make(chan int)
	results := make(chan result, len(jobs))
	var wg sync.WaitGroup

	for i := 0; i < p.workers; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for index := range queue {
				if err := ctx.Err(); err != nil {
					results <- result{index: index, err: err}
					continue
				}
				results <- result{index: index, err: jobs[index](ctx)}
			}
		}()
	}

	go func() {
		defer close(queue)
		for i := range jobs {
			select {
			case queue <- i:
			case <-ctx.Done():
				return
			}
		}
	}()

	go func() {
		wg.Wait()
		close(results)
	}()

	errs := make([]error, len(jobs))
	for item := range results {
		errs[item.index] = item.err
	}
	return errs
}

func main() {
	pool, _ := NewWorkerPool(3)
	jobs := []Job{
		func(context.Context) error { fmt.Println("job A"); return nil },
		func(context.Context) error { fmt.Println("job B"); return nil },
		func(context.Context) error { fmt.Println("job C"); return nil },
	}
	for _, err := range pool.Run(context.Background(), jobs) {
		if err != nil {
			fmt.Println("job failed:", err)
		}
	}
}
