local function uiScale(layerCollector)
	local v = 1

	while layerCollector ~= nil and not layerCollector:IsA("LayerCollector") do
		local uiScale2 = layerCollector:FindFirstChildWhichIsA("UIScale")

		if uiScale2 ~= nil then
			v *= uiScale2.Scale
		end

		layerCollector = layerCollector.Parent
	end

	return v
end

return uiScale
