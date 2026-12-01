local set = {}

local function warnOnce(p: string)
	if not set[p] then
		set[p] = true
		warn(p)
	end
end

return warnOnce
