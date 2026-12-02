package.path = package.path .. ';../../?.lua'
require "util"
local inspect = require "inspect"
local aoc = require "lib.aoc"

local lines = lines_from(arg[1] or ('../input/'..string.gsub(arg[0],'lua','txt')))
local P1, P2 = 0, 0

local prog = lines[1] ---@type string
local waypoints = "roygbv"
local wp = {r=1,o=2,y=3,g=4,b=5,v=6}
local w = {6,1,2,3,4,5}
local rt = {r=0,o=1,y=2,g=3,b=4,v=5}
local pos = 1

local dist = "rvbgyo"
local di = {r=1,o=6,y=5,g=4,b=3,v=2}

local function rotate(t,n)
    -- pos right, neg left
    local ret = {}
    for i=1,#t do
        ret[i] = t[i]
    end
    for i=1, math.abs(n) do
       if n > 0 then
        table.insert(ret,1,table.remove(ret))
       elseif n < 0 then
        table.insert(ret,table.remove(ret,1))
       end
    end
    return ret
end

local prog2 = {}
for i=1,#prog do

    local instr = prog:sub(i,i)
    local currwp = waypoints:sub(pos,pos)
    local wt = rotate(w,rt[currwp])

    P1 = P1 + wt[wp[instr]]
    pos = (P1 % 6) + 1
    -- print("instr",instr)
    -- print("currwp", currwp)
    -- print("P1",P1)
    -- print(inspect(wt))

    table.insert(prog2,instr)
end


table.sort(prog2, function(a,b) return di[a]< di[b] end)

prog = table.concat(prog2)
print(prog)
pos = 1
for i=1,#prog do

    local instr = prog:sub(i,i)
    local currwp = waypoints:sub(pos,pos)
    local wt = rotate(w,rt[currwp])

    P2 = P2 + wt[wp[instr]]
    pos = (P2 % 6) + 1
    -- print("instr",instr)
    -- print("currwp", currwp)
    -- print("P1",P1)
    -- print(inspect(wt))
end



print('\n2026 Day Two')
print(string.format('Part 1 - Answer %s',P1)) -- 3397
print(string.format('Part 2 - Answer %d', P2)) -- 5515
