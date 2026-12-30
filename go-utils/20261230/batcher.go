package main

import (
	"errors"
	"sync"
)

type Batcher[T any] struct {
	mu       sync.Mutex
	maxSize  int
	items    []T
}

func NewBatcher[T any](maxSize int) (*Batcher[T], error) {
	if maxSize < 1 {
		return nil, errors.New("maxSize must be at least 1")
	}
	return &Batcher[T]{maxSize: maxSize, items: make([]T, 0, maxSize)}, nil
}

// Add appends an item and returns a full batch when the size limit is reached.
func (b *Batcher[T]) Add(item T) []T {
	b.mu.Lock()
	defer b.mu.Unlock()

	b.items = append(b.items, item)
	if len(b.items) < b.maxSize {
		return nil
	}
	return b.takeLocked()
}

// Flush returns all pending items, even if the batch is not full.
func (b *Batcher[T]) Flush() []T {
	b.mu.Lock()
	defer b.mu.Unlock()
	if len(b.items) == 0 {
		return nil
	}
	return b.takeLocked()
}

func (b *Batcher[T]) takeLocked() []T {
	batch := append([]T(nil), b.items...)
	b.items = make([]T, 0, b.maxSize)
	return batch
}

func (b *Batcher[T]) Pending() int {
	b.mu.Lock()
	defer b.mu.Unlock()
	return len(b.items)
}
