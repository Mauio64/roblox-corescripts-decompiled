local HttpService = game:GetService("HttpService")

local v5 = nil

return {
	Get = function(p2)
		if v5 == nil then
			v5 = HttpService:GenerateGUID(false)
		end

		return v5
	end,
	Refresh = function(self)
		local guid = HttpService:GenerateGUID(false)
		v5 = guid
		return guid
	end
}
