package utilities

// Frequencies counts occurrences of comparable values without modifying input.
func Frequencies[T comparable](values []T) map[T]int {
	counts := make(map[T]int)
	for _, value := range values {
		counts[value]++
	}
	return counts
}
