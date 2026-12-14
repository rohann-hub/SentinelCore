package main

import (
	"fmt"
	"time"
)

func main() {
	limiter := time.Tick(170 * time.Millisecond)
	for req := 1; req <= 4; req++ {
		<-limiter
		fmt.Printf("[Limiter 8870] Request %d allowed at %v\n", req, time.Now().Format("15:04:05.000"))
	}
}
