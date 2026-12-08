local v5 = false

return {
	isInFlight = function()
		return v5
	end,
	setInFlight = function(p2)
		v5 = p2
	end
}
