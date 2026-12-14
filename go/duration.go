package utilities

import (
 "fmt"
 "os"
 "time"
)

// EnvDuration reads a positive duration or uses the fallback.
func EnvDuration(key string, fallback time.Duration) (time.Duration, error) {
 value, exists := os.LookupEnv(key)
 duration := fallback
 if exists {
  parsed, err := time.ParseDuration(value)
  if err != nil { return 0, fmt.Errorf("%s: %w", key, err) }
  duration = parsed
 }
 if duration <= 0 { return 0, fmt.Errorf("%s: duration must be positive", key) }
 return duration, nil
}
