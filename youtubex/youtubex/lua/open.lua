-- With the Python server running:  lua lua/open.lua "https://youtu.be/VIDEO_ID"
local link = arg[1] or ""
local id
for _, start in ipairs({ "v=", "youtu%.be/", "shorts/", "embed/" }) do
  id = id or link:match(start .. "([%w_-]+)")
end
if not id or #id ~= 11 then
  print('Usage: lua lua/open.lua "<youtube link>"')
  os.exit(1)
end

-- Only the checked video id goes into the command
local url = "http://localhost:8001/?link=youtu.be/" .. id
if package.config:sub(1, 1) == "\\" then          -- Windows
  os.execute('start "" "' .. url .. '"')
elseif os.execute("command -v open >/dev/null 2>&1 && test $(uname) = Darwin") then
  os.execute('open "' .. url .. '"')
else                                              -- Linux
  os.execute('xdg-open "' .. url .. '"')
end
