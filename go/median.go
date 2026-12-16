package utilities

import (
 "math"
 "sort"
)

// Median returns the median of finite values without modifying the input.
func Median(values []float64) (float64, bool) {
 if len(values) == 0 { return 0, false }
 copyValues := append([]float64(nil), values...)
 for _, v := range copyValues {
  if math.IsNaN(v) || math.IsInf(v, 0) { return 0, false }
 }
 sort.Float64s(copyValues)
 mid := len(copyValues)/2
 if len(copyValues)%2 != 0 { return copyValues[mid], true }
 a, b := copyValues[mid-1], copyValues[mid]
 if a == b { return a, true }
 return a/2 + b/2, true
}
