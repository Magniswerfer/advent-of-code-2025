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
  res:write("---- INIT ----", "dial: ", dial, ", zero_passes: ", zero_passes, "\n")
  local init_dial = dial
  if move.dir == "R" then
    for i = 1, move.step, 1 do
      dial = dial + 1
      if dial > 99 then
        dial = 0
      end
      if dial == 0 then
        zero_passes = zero_passes + 1
        res:write("------------------------------", "\n")
      end
      res:write("dial: ", dial, ", zero_passes: ", zero_passes, "\n")
    end
    if dial == 0 then times_zero = times_zero + 1 end

    print("Init dial: ", init_dial, "R Step: ", move.step, "dial val: ", dial,
      "zero_passes: ", zero_passes)
  elseif move.dir == "L" then
    for i = 1, move.step, 1 do
      dial = dial - 1
      if dial < 0 then
        dial = 99
      end
      if dial == 0 then
        zero_passes = zero_passes + 1
        res:write("------------------------------", "\n")
      end
      res:write("dial: ", dial, ", zero_passes: ", zero_passes, "\n")
    end
    if dial == 0 then times_zero = times_zero + 1 end
    print("Init dial: ", init_dial, "L Step: ", move.step, "dial val: ", dial,
      "zero_passes: ", zero_passes)
  end
end

local file = 'input.txt'
local lines = lines_from(file)

--k key, v value
for k, v in pairs(lines) do
  move_dial(get_move(v))
end

print('Last Dial val: ', dial)
print('Times at zero: ', times_zero)
print('Times past zero: ', zero_passes)

res:close()
