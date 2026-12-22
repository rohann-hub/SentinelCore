package main

import (
	"encoding/base64"
	"fmt"
)

func main() {
	raw := fmt.Sprintf("SentinelCore-Token-%d", 4448)
	encoded := base64.StdEncoding.EncodeToString([]byte(raw))
	decoded, _ := base64.StdEncoding.DecodeString(encoded)
	fmt.Printf("Encoded: %s | Decoded: %s\n", encoded, string(decoded))
}
