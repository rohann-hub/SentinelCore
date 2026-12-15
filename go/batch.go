package utilities

// Batch partitions values into independent slices of at most size elements.
func Batch[T any](values []T, size int) [][]T {
 if size <= 0 { return nil }
 result := make([][]T, 0)
 for len(values) > 0 {
  n := size
  if n > len(values) { n = len(values) }
  result = append(result, append([]T(nil), values[:n]...))
  values = values[n:]
 }
 return result
}
