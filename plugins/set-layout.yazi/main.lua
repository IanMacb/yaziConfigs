-- ~/.config/yazi/plugins/set-layout.yazi/init.lua
--- @sync entry

local function entry(self, job)
    -- local layout = split(job.args)
    -- local layout = {tonumber(job.args[0]), tonumber(job.args[1]), tonumber(job.args[2])}
    local layout = { 1, 2, 3 }
    -- local v = ""
    -- for i, j in pairs(rt.mgr.ratio)
    -- do
    --     v = v .. tostring(j)
    -- end

    rt.mgr.ratio = { 1, 2, 3 }

    if ya.emit then
        ya.emit("app:resize", {})
    else
        ya.app_emit("resize", {})
    end

    -- ya.notify({ title = "", content = v, timeout = 10 })
    -- if #layout >= 3 then
    --     rt.mgr.ratio = layout
    --     -- ya.notify({title = "bad", content = tostring(layout), level = "warn", timeout = 5})
    --     ya.emit("app:resize", {})
    --     -- ya.notify({ title = "Layout Set", content = table.concat(layout, ", "), level = "info", timeout = 1000})
    -- else
    --     ya.notify({ title = "Failed", content = "len != 3", level = "warn", timeout = 3 })
    -- end
end

return { entry = entry }
