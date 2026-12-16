package utilities

import (
 "bufio"
 "fmt"
 "io"
)

// ReadLines reads text with explicit limits on line count and scanner buffer size.
func ReadLines(r io.Reader, maxLines, maxBytes int) ([]string, error) {
 if maxLines < 1 || maxBytes < 1 { return nil, fmt.Errorf("limits must be positive") }
 scanner := bufio.NewScanner(r)
 initial := 4096
 if maxBytes < initial { initial = maxBytes }
 scanner.Buffer(make([]byte, initial), maxBytes)
 lines := make([]string, 0)
 for scanner.Scan() {
  if len(lines) == maxLines { return nil, fmt.Errorf("line count exceeded") }
  lines = append(lines, scanner.Text())
 }
 if err := scanner.Err(); err != nil { return nil, err }
 return lines, nil
}
