package main

import (
	"fmt"
	"net"
	"time"
)

func CheckTCP(host string, port int, timeout time.Duration) bool {
	conn, err := net.DialTimeout("tcp", fmt.Sprintf("%s:%d", host, port), timeout)
	if err != nil {
		return false
	}
	_ = conn.Close()
	return true
}

func main() {
	fmt.Printf("[Probe 2430] 127.0.0.1:%d open=%v\n", 3206, CheckTCP("127.0.0.1", 3206, 200*time.Millisecond))
}
