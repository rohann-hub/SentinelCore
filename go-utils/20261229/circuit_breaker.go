package main

import (
	"errors"
	"fmt"
	"sync"
	"time"
)

var ErrCircuitOpen = errors.New("circuit breaker is open")

type CircuitBreaker struct {
	mu          sync.Mutex
	failures    int
	threshold   int
	resetAfter  time.Duration
	openedAt    time.Time
	open        bool
}

func NewCircuitBreaker(threshold int, resetAfter time.Duration) (*CircuitBreaker, error) {
	if threshold < 1 {
		return nil, errors.New("threshold must be at least 1")
	}
	if resetAfter <= 0 {
		return nil, errors.New("reset duration must be positive")
	}
	return &CircuitBreaker{threshold: threshold, resetAfter: resetAfter}, nil
}

func (b *CircuitBreaker) Execute(fn func() error) error {
	b.mu.Lock()
	if b.open {
		if time.Since(b.openedAt) < b.resetAfter {
			b.mu.Unlock()
			return ErrCircuitOpen
		}
		b.open = false
		b.failures = 0
	}
	b.mu.Unlock()

	err := fn()
	b.mu.Lock()
	defer b.mu.Unlock()
	if err != nil {
		b.failures++
		if b.failures >= b.threshold {
			b.open = true
			b.openedAt = time.Now()
		}
		return err
	}
	b.failures = 0
	return nil
}

func main() {
	breaker, _ := NewCircuitBreaker(2, time.Second)
	err := breaker.Execute(func() error { return errors.New("temporary failure") })
	fmt.Println("first call:", err)
}
