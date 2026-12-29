package main

import (
	"context"
	"errors"
	"fmt"
)

var ErrQueueClosed = errors.New("queue is closed")

type BoundedQueue[T any] struct {
	items  chan T
	closed chan struct{}
}

func NewBoundedQueue[T any](capacity int) (*BoundedQueue[T], error) {
	if capacity < 1 {
		return nil, errors.New("capacity must be at least 1")
	}
	return &BoundedQueue[T]{
		items:  make(chan T, capacity),
		closed: make(chan struct{}),
	}, nil
}

func (q *BoundedQueue[T]) Enqueue(ctx context.Context, value T) error {
	select {
	case <-q.closed:
		return ErrQueueClosed
	default:
	}
	select {
	case <-q.closed:
		return ErrQueueClosed
	case <-ctx.Done():
		return ctx.Err()
	case q.items <- value:
		return nil
	}
}

func (q *BoundedQueue[T]) Dequeue(ctx context.Context) (T, error) {
	var zero T
	select {
	case value := <-q.items:
		return value, nil
	case <-q.closed:
		select {
		case value := <-q.items:
			return value, nil
		default:
			return zero, ErrQueueClosed
		}
	case <-ctx.Done():
		return zero, ctx.Err()
	}
}

func (q *BoundedQueue[T]) Close() {
	select {
	case <-q.closed:
	default:
		close(q.closed)
	}
}

func main() {
	queue, _ := NewBoundedQueue[int](2)
	_ = queue.Enqueue(context.Background(), 42)
	value, err := queue.Dequeue(context.Background())
	fmt.Println(value, err)
	queue.Close()
}
