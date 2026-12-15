package utilities

import "time"

// Backoff doubles the base delay up to the supplied maximum.
func Backoff(base, maximum time.Duration, attempt uint) time.Duration {
 if base <= 0 || maximum <= 0 { return 0 }
 if base >= maximum { return maximum }
 for attempt > 0 {
  if base > maximum/2 { return maximum }
  base *= 2
  attempt--
 }
 return base
}
