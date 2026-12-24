require("git"):setup({ order = 0 })

require("githead"):setup({
	branch_prefix = "",
	branch_borders = "",
})

ps.sub("ind-app-title", function(args)
	args.value = "yazi: " .. ya.readable_path(tostring(cx.active.current.cwd))
	return args
end)
