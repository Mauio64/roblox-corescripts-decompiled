local v5 = false

return {
	mark = function()
		v5 = true
	end,
	clear = function()
		v5 = false
	end,
	consume = function()
		local v6 = v5
		v5 = false
		return v6
	end
}
