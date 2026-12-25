-- Min-priority queue implemented with a binary heap.
local PriorityQueue = {}
PriorityQueue.__index = PriorityQueue

function PriorityQueue.new()
    return setmetatable({ heap = {} }, PriorityQueue)
end

function PriorityQueue:size()
    return #self.heap
end

function PriorityQueue:is_empty()
    return #self.heap == 0
end

function PriorityQueue:push(value, priority)
    assert(priority ~= nil, "priority is required")
    local heap = self.heap
    local node = { value = value, priority = priority }
    heap[#heap + 1] = node

    local index = #heap
    while index > 1 do
        local parent = math.floor(index / 2)
        if heap[parent].priority <= node.priority then break end
        heap[index] = heap[parent]
        index = parent
    end
    heap[index] = node
end

function PriorityQueue:pop()
    local heap = self.heap
    if #heap == 0 then return nil end

    local root = heap[1]
    local last = table.remove(heap)
    if #heap > 0 then
        local index = 1
        while true do
            local left, right = index * 2, index * 2 + 1
            if left > #heap then break end
            local child = left
            if right <= #heap and heap[right].priority < heap[left].priority then
                child = right
            end
            if heap[child].priority >= last.priority then break end
            heap[index] = heap[child]
            index = child
        end
        heap[index] = last
    end
    return root.value, root.priority
end

-- Demo
local jobs = PriorityQueue.new()
jobs:push("background scan", 5)
jobs:push("critical alert", 1)
jobs:push("routine check", 3)
print("Next job:", jobs:pop())

return PriorityQueue
