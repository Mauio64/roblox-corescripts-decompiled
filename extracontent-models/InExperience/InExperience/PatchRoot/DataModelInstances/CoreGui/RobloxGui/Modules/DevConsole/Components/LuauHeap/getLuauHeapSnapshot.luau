local HttpService = game:GetService("HttpService")

require(script.Parent.LuauHeapTypes)
local requestLuauHeapSnapshot = require(script.Parent.requestLuauHeapSnapshot)

local function getLuauHeapSnapshot(flag: boolean)
	local jsonDecode = HttpService:JSONDecode((requestLuauHeapSnapshot(flag)))

	if type(jsonDecode) ~= "table" or type(jsonDecode.Report) ~= "table" then
		error("The profiler returned an invalid snapshot.", 0)
	end

	local report = jsonDecode.Report

	if
		type(report.Graph) ~= "table"
		or type(report.Graph.Children) ~= "table"
		or type(report.TagBreakdown) ~= "table"
		or type(report.MemcatBreakdown) ~= "table"
		or type(report.UserdataBreakdown) ~= "table"
	then
		error("The profiler returned an invalid snapshot.", 0)
	end

	report.Refs = jsonDecode.Refs
	return report
end

return getLuauHeapSnapshot
