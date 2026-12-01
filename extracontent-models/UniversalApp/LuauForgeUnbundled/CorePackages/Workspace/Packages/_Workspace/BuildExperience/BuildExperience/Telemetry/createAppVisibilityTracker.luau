local function createAppVisibilityTracker(p2)
	local v5 = false
	p2.OnHide:Connect(function()
		v5 = true
	end)
	p2.OnUnhide:Connect(function()
		v5 = false
	end)
	return function()
		return v5
	end
end

return createAppVisibilityTracker
