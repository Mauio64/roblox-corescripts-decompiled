local module = require("@luauforge/bundled/dMt")

local function routePagesOverCurrentHistory(p2, list, p3)
	local history = if type(p2) == "table" then p2.history else nil
	local v5 = if type(history) == "table" then history[#history] else nil
	local v6 = if type(v5) == "table" then v5[1] else nil
	local name = if type(v6) == "table" then v6.name else nil

	if name == nil or name == module.Startup or name == module.PlatformAccountRouter then
		local v7 = {
			{ name = p3 }
		}

		for i, item in ipairs(list) do
			table.insert(v7, item)
		end

		return {
			{
				{ name = p3 }
			},
			v7
		}
	else
		local clone = table.clone(v5)

		for i, item in ipairs(list) do
			table.insert(clone, item)
		end

		return { clone }
	end
end

return routePagesOverCurrentHistory
