package utilities

// Unique returns distinct values in their original order.
func Unique[T comparable](values []T) []T {
 seen := make(map[T]struct{}, len(values))
 result := make([]T, 0, len(values))
 for _, value := range values {
  if _, exists := seen[value]; exists { continue }
  seen[value] = struct{}{}
  result = append(result, value)
 }
 return result
}
