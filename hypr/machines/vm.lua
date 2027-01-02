-- hypr/machines/vm.lua
-- VMware only


hl.monitor({
    output      = "",
    mode        = "1920x1080@60",
    position    = "auto",
    scale       = 1,
})


-- Draw apps with the CPU to avoid a VMware graphics bug
hl.env("LIBGL_ALWAYS_SOFTWARE", "1")
