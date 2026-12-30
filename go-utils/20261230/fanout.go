package main

import "context"

// FanOut copies each input value to every output channel.
// It stops promptly when ctx is cancelled. The caller owns and closes outputs.
func FanOut[T any](ctx context.Context, input <-chan T, outputs ...chan<- T) error {
	for {
		select {
		case <-ctx.Done():
			return ctx.Err()
		case value, ok := <-input:
			if !ok {
				return nil
			}
			for _, output := range outputs {
				select {
				case output <- value:
				case <-ctx.Done():
					return ctx.Err()
				}
			}
		}
	}
}
