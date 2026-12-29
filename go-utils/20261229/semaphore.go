package main

import (
	"context"
	"fmt"
)

type Semaphore struct {
	slots chan struct{}
}

func NewSemaphore(limit int) (*Semaphore, error) {
	if limit < 1 {
		return nil, fmt.Errorf("limit must be at least 1")
	}
	return &Semaphore{slots: make(chan struct{}, limit)}, nil
}

func (s *Semaphore) Acquire(ctx context.Context) error {
	select {
	case s.slots <- struct{}{}:
		return nil
	case <-ctx.Done():
		return ctx.Err()
	}
}

func (s *Semaphore) Release() {
	select {
	case <-s.slots:
	default:
		panic("semaphore release without acquire")
	}
}

func (s *Semaphore) InUse() int {
	return len(s.slots)
}

func main() {
	sem, _ := NewSemaphore(2)
	if err := sem.Acquire(context.Background()); err != nil {
		fmt.Println(err)
		return
	}
	fmt.Println("slots in use:", sem.InUse())
	sem.Release()
}
