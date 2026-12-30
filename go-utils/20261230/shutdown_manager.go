package main

import (
	"context"
	"errors"
	"sync"
)

type ShutdownFunc func(context.Context) error

type ShutdownManager struct {
	mu      sync.Mutex
	hooks   []ShutdownFunc
	running bool
}

func (m *ShutdownManager) Register(fn ShutdownFunc) error {
	if fn == nil {
		return errors.New("shutdown function cannot be nil")
	}
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.running {
		return errors.New("shutdown has already started")
	}
	m.hooks = append(m.hooks, fn)
	return nil
}

// Shutdown runs registered hooks in reverse registration order.
func (m *ShutdownManager) Shutdown(ctx context.Context) error {
	m.mu.Lock()
	if m.running {
		m.mu.Unlock()
		return errors.New("shutdown has already started")
	}
	m.running = true
	hooks := append([]ShutdownFunc(nil), m.hooks...)
	m.mu.Unlock()

	var joined error
	for i := len(hooks) - 1; i >= 0; i-- {
		if err := ctx.Err(); err != nil {
			joined = errors.Join(joined, err)
			break
		}
		joined = errors.Join(joined, hooks[i](ctx))
	}
	return joined
}
