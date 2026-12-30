package main

import "sync"

type flightCall[V any] struct {
	wg    sync.WaitGroup
	value V
	err   error
}

type SingleFlight[K comparable, V any] struct {
	mu    sync.Mutex
	calls map[K]*flightCall[V]
}

func NewSingleFlight[K comparable, V any]() *SingleFlight[K, V] {
	return &SingleFlight[K, V]{calls: make(map[K]*flightCall[V])}
}

// Do runs fn once for concurrent callers using the same key.
// All callers receive the result from the in-flight call.
func (g *SingleFlight[K, V]) Do(key K, fn func() (V, error)) (V, error) {
	g.mu.Lock()
	if call, ok := g.calls[key]; ok {
		g.mu.Unlock()
		call.wg.Wait()
		return call.value, call.err
	}

	call := &flightCall[V]{}
	call.wg.Add(1)
	g.calls[key] = call
	g.mu.Unlock()

	call.value, call.err = fn()
	call.wg.Done()

	g.mu.Lock()
	delete(g.calls, key)
	g.mu.Unlock()
	return call.value, call.err
}
