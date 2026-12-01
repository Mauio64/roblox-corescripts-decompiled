local function createAppVisibilityTracker(p)
	local v = false
	p.OnHide:Connect(function()
		v = true
	end)
	p.OnUnhide:Connect(function()
		v = false
	end)
	return function()
		return v
	end
end

return createAppVisibilityTracker
