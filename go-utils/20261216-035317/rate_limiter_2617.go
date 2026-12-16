package main

import (
	"fmt"
	"time"
)

func main() {
	limiter := time.Tick(66 * time.Millisecond)
	for req := 1; req <= 4; req++ {
		<-limiter
		fmt.Printf("[Limiter 2617] Request %d allowed at %v\n", req, time.Now().Format("15:04:05.000"))
	}
}
