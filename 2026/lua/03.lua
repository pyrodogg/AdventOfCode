package.path = package.path .. ';../../?.lua'
require "util"
local inspect = require "inspect"
local aoc = require "lib.aoc"

local lines = lines_from(arg[1] or ('../input/'..string.gsub(arg[0],'lua','txt')))
local P1, P2 = 0, 0

local grid = {}
local trees = {}

local tc = 1
for y,v in pairs(lines) do
    grid[y] = grid[y] or {}
    for x=1,#v do
        local c = v:sub(x,x)
        if c == "#" then
            local t = {x=x,y=y,id=tc}
            table.insert(trees,t)
            grid[y][x] = t
            tc = tc +1
        end
    end
end

local W, H, oob = aoc.bounds(lines)

-- for _, t in pairs(trees) do
--     local ma = math.max(W-t.x,H-t.y)

--     for d=1,ma do
--         if grid[t.y][t.x+d] and grid[t.y+d] and grid[t.y+d][t.x] and grid[t.y+d][t.x+d] then
--             P1 = P1 + 1
--         end
--     end
-- end

for y=1,H do
    for x=1,W do
        if grid[y][x] then
            -- Always top-left most corner
            for ty=y,H do
                --local sx = ty==y and x+1 or 1
                for tx=x+1,W do
                    if grid[ty][tx] then -- first corner turning right
                        -- check slope and candidates
                        local dy = ty - y
                        local dx = tx - x

                        -- second and third corners
                        if grid[ty+dx] and grid[ty+dx][tx-dy] and grid[y+dx] and grid[y+dx][x-dy] then
                            if ty == y then
                                --Rigid P1 squares with a flat top line
                                P1 = P1 + 1
                            end
                            P2= P2 + 1
                        end
                    end
                end
            end
        end
    end
end


print('\n2026 Day Three')
print(string.format('Part 1 - Answer %s',P1)) -- 285
print(string.format('Part 2 - Answer %d', P2)) -- 912
