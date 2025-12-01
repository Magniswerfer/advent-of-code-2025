local dial = 50
local times_zero = 0
local zero_passes = 0

local res = io.open("new.txt", "w")

-- see if the file exists
function file_exists(file)
    local f = io.open(file, "rb")
    if f then f:close() end
    return f ~= nil
end

-- get all lines from a file, returns an empty
-- list/table if the file does not exist
function lines_from(file)
    if not file_exists(file) then return {} end
    local lines = {}
    for line in io.lines(file) do
        lines[#lines + 1] = line
    end
    return lines
end

function get_move(input)
    -- input is a stringe, e.g. R32, we need the R
    local move = {}
    move.dir = string.sub(input, 1, 1)
    move.step = tonumber(string.sub(input, 2, 5))
    return move
end

function move_dial(move)
    if move.dir == "R" then
        local crossings = math.floor((dial + move.step) / 100)
        zero_passes = zero_passes + crossings
        dial = (dial + move.step) % 100
    elseif move.dir == "L" then
        local crossings
        if dial == 0 then
            crossings = math.floor(move.step / 100)
        else
            crossings = math.floor((move.step - dial + 100) / 100)
        end
        zero_passes = zero_passes + crossings
        dial = (dial - move.step) % 100
    end
end

local file = 'input.txt'
local lines = lines_from(file)

--k key, v value
for k, v in pairs(lines) do
    move_dial(get_move(v))
end

print('Last Dial val: ', dial)
print('Times past zero: ', zero_passes)

res:close()
