local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")

local function requestLuauHeapSnapshot(flag: boolean)
	if flag then
		return HeapProfilerService:ClientRequestDataAsync(Players.LocalPlayer)
	end

	return HeapProfilerService:ServerRequestDataAsync()
end

return requestLuauHeapSnapshot
