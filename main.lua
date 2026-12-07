--- @since 26.9.1
--- @sync entry

return {
	entry = function(_, job)
		local cmd = job.args[1]
		if not cmd then
			ya.err("smart-open: no command given")
			return
		end

		-- `#selected` counts only files explicitly marked with <Space>.
		-- `%s` is escaped by Yazi itself; `.` is the shell's working
		-- directory, which Yazi sets to the current directory.
		local run = #cx.active.selected > 0 and (cmd .. " %s") or (cmd .. " .")

		ya.emit("shell", { run = run, orphan = true })

		-- Must come after `shell`: the shell task snapshots the selection
		-- when its action runs, i.e. before this `escape` clears it.
		ya.emit("escape", { select = true })
	end,
}
