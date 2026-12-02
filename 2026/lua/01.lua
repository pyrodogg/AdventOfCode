package.path = package.path .. ';../../?.lua'
require "util"
local inspect = require "inspect"
local aoc = require "lib.aoc"

local lines = lines_from(arg[1] or ('../input/'..string.gsub(arg[0],'lua','txt')))
local P1, P2 = 0, 0

local set = {}
local heap = {}
local heap_idx = 1
for k,v in pairs(lines) do
    local code = v
    local acc = heap[set[code]] or {c=tonumber(code), v=0}
    acc.v = acc.v + 1

    if (set[code]) then
        heap[set[code]] = acc
    else
        heap[heap_idx] = acc
        set[code] = heap_idx
        heap_idx = heap_idx + 1
    end
end

table.sort(heap, function(a,b) return a.v>b.v end)

--print(inspect(heap[1]),inspect(heap[2]),inspect(heap[3]))
P1 = heap[1].c *heap[2].c*heap[3].c

table.sort(heap, function(a,b) return a.v<b.v end)

P2 = heap[1].c *heap[2].c*heap[3].c


print('\n2026 Day One')
print(string.format('Part 1 - Answer %s',P1)) -- 52416072
print(string.format('Part 2 - Answer %d', P2)) -- 21901376

