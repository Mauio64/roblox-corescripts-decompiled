local v5 = {}
function LUAUFORGE_MODULE_GLOBALS_afq_trigger()
	return collectgarbage("collect")
end

function v5.collect()
	pcall(LUAUFORGE_MODULE_GLOBALS_afq_trigger)
	pcall(LUAUFORGE_MODULE_GLOBALS_afq_trigger)
	task.wait()
end

return v5
