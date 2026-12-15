package main

import "fmt"

type RingBuffer struct {
	data []int
	size int
	pos  int
}

func NewRingBuffer(size int) *RingBuffer {
	return &RingBuffer{data: make([]int, 0, size), size: size}
}

func (r *RingBuffer) Push(val int) {
	if len(r.data) < r.size {
		r.data = append(r.data, val)
		return
	}
	r.data[r.pos] = val
	r.pos = (r.pos + 1) % r.size
}

func main() {
	rb := NewRingBuffer(6)
	for i := 1; i <= 6+2; i++ {
		rb.Push(i * 10)
	}
	fmt.Printf("[Ring 2136] Buffer state: %v\n", rb.data)
}
