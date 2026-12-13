package utilities

import ("encoding/json"; "io"; "time")

// Log writes a timestamped JSON event.
func Log(w io.Writer, level, message string) error {
 return json.NewEncoder(w).Encode(map[string]string{"time":time.Now().UTC().Format(time.RFC3339Nano),"level":level,"message":message})
}
