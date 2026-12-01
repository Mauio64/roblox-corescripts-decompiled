return function(object)
	local success, result = pcall(function()
		return object:GetRobloxArchitecture()
	end)

	if success and type(result) == "string" and result ~= "" then
		return "/" .. result
	end

	return ""
end
