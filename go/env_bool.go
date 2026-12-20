package utilities

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

// EnvBool reads a boolean environment variable, using fallback when unset.
func EnvBool(key string, fallback bool) (bool, error) {
	value, exists := os.LookupEnv(key)
	if !exists {
		return fallback, nil
	}
	parsed, err := strconv.ParseBool(strings.TrimSpace(value))
	if err != nil {
		return false, fmt.Errorf("%s: invalid boolean", key)
	}
	return parsed, nil
}
