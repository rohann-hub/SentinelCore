package utilities

import "sync"

// RunJobs executes jobs with bounded concurrency and preserves result order.
func RunJobs[T any, R any](jobs []T, workers int, run func(T) R) []R {
 if workers < 1 { workers = 1 }
 if workers > len(jobs) { workers = len(jobs) }
 results := make([]R,len(jobs))
 indices := make(chan int)
 var wg sync.WaitGroup
 for i:=0;i<workers;i++ { wg.Add(1); go func(){ defer wg.Done(); for index:=range indices { results[index]=run(jobs[index]) } }() }
 for i:=range jobs { indices<-i }
 close(indices)
 wg.Wait()
 return results
}
