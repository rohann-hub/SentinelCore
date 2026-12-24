package main

import (
	"errors"
	"fmt"
	"time"
)

func RetryWithBackoff(attempts int, sleep time.Duration, fn func() error) error {
	for i := 0; i < attempts; i++ {
		if err := fn(); err == nil {
			return nil
		}
		time.Sleep(sleep)
		sleep *= 2
	}
	return errors.New("max retry attempts exhausted")
}

func main() {
	tryCount := 0
	err := RetryWithBackoff(5, 30*time.Millisecond, func() error {
		tryCount++
		if tryCount < 2 {
			return errors.New("transient error")
		}
		fmt.Printf("[Task 6075] Succeeded on try %d\n", tryCount)
		return nil
	})
	if err != nil {
		fmt.Println("Failed:", err)
	}
}
