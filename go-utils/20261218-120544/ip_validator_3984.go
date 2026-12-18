package main

import (
	"fmt"
	"net"
)

func ClassifyIP(ipStr string) string {
	ip := net.ParseIP(ipStr)
	if ip == nil {
		return "invalid"
	}
	if ip.IsPrivate() {
		return "private"
	}
	return "public"
}

func main() {
	sample := fmt.Sprintf("10.0.1.%d", 200)
	fmt.Printf("[Net 3984] %s -> %s\n", sample, ClassifyIP(sample))
}
