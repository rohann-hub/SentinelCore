package main

import (
	"fmt"
	"time"
)

func main() {
	limiter := time.Tick(151 * time.Millisecond)
	for req := 1; req <= 4; req++ {
		<-limiter
		fmt.Printf("[Limiter 8699] Request %d allowed at %v\n", req, time.Now().Format("15:04:05.000"))
	}
}
