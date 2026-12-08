local v5 = {}
function LUAUWEAVE_MODULE_GLOBALS_GO_trigger()
	return collectgarbage("collect")
end

function v5.collect()
	pcall(LUAUWEAVE_MODULE_GLOBALS_GO_trigger)
	pcall(LUAUWEAVE_MODULE_GLOBALS_GO_trigger)
	task.wait()
end

return v5
