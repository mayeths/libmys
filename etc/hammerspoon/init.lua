hs.console.clearConsole()
print("------------------------------------")
print(">>>> Loading hammerspoon config <<<<")
print("------------------------------------")
require("modules.clipboard")
require("modules.clash_routes")
require("modules.test")
hs.alert.show("Hammerspoon config load success")

local function dirname(path)
  return path:gsub("/+$", ""):match("(.+)/[^/]+$")
end

local function resolveSymlink(path)
  local attr = hs.fs.symlinkAttributes(path)
  if not attr or attr.mode ~= "link" then
    return path
  end
  local target = attr.target
  if not target or target == "" then
    return path
  end
  if target:sub(1, 1) == "/" then
    return target
  end
  return dirname(path) .. "/" .. target
end

local reloadTimer = nil

function reloadConfigCallback(files)
  local doReload = false
  for _, file in pairs(files) do
    if file:sub(-4) == ".lua" then
      doReload = true
    end
  end
  if doReload then
    if reloadTimer then
      reloadTimer:stop()
    end
    reloadTimer = hs.timer.doAfter(2, function()
      hs.reload()
    end)
  end
end

local configPath = os.getenv("HOME") .. "/.hammerspoon/"
local watchPaths = {
  configPath,
  resolveSymlink(configPath),
  resolveSymlink(configPath .. "init.lua"),
  resolveSymlink(configPath .. "modules"),
}

reloadWatchers = {}
local seenWatchPaths = {}
for _, path in ipairs(watchPaths) do
  if path and path ~= "" then
    local attr = hs.fs.attributes(path)
    local dir = attr and attr.mode == "directory" and path or path:match("(.+)/[^/]+$")
    if dir and not seenWatchPaths[dir] then
      seenWatchPaths[dir] = true
      table.insert(reloadWatchers, hs.pathwatcher.new(dir, reloadConfigCallback):start())
      print("Reload watcher started: " .. dir)
    end
  end
end
