package main

import (
	"crypto/sha256"
	"fmt"
)

func HashPayload(input string) string {
	sum := sha256.Sum256([]byte(input))
	return fmt.Sprintf("%x", sum)
}

func main() {
	payload := fmt.Sprintf("sentinel-node-%d", 8858)
	fmt.Println("SHA-256:", HashPayload(payload))
}
