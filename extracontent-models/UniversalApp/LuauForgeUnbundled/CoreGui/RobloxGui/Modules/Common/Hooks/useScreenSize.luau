local module = require("@luauforge/bundled/inl")

local GuiService = game:GetService("GuiService")

return {
	isBottomSheetMode = function(p2, p3): boolean
		return p2 == Enum.DisplaySize.Small and p3.X <= p3.Y
	end,
	useIsBottomSheet = function()
		local currentCamera = workspace.CurrentCamera
		local function measure(): boolean
			local viewportDisplaySize = GuiService.ViewportDisplaySize
			local v5 = if currentCamera then currentCamera.ViewportSize else Vector2.zero
			return viewportDisplaySize == Enum.DisplaySize.Small and v5.X <= v5.Y
		end

		local state, setState = module.useState(measure)

		module.useEffect(function()
			local viewportDisplaySize = GuiService.ViewportDisplaySize
			local v6 = if currentCamera then currentCamera.ViewportSize else Vector2.zero
			setState(viewportDisplaySize == Enum.DisplaySize.Small and v6.X <= v6.Y)
			local connections = { GuiService:GetPropertyChangedSignal("ViewportDisplaySize"):Connect(function()
					local viewportDisplaySize2 = GuiService.ViewportDisplaySize
					local v9 = if currentCamera then currentCamera.ViewportSize else Vector2.zero
					setState(viewportDisplaySize2 == Enum.DisplaySize.Small and v9.X <= v9.Y)
				end) }

			if currentCamera then
				table.insert(
					connections,
					currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
						local viewportDisplaySize2 = GuiService.ViewportDisplaySize
						local v9 = if currentCamera then currentCamera.ViewportSize else Vector2.zero
						setState(viewportDisplaySize2 == Enum.DisplaySize.Small and v9.X <= v9.Y)
					end)
				)
			end

			return function()
				for k, connection in connections do
					connection:Disconnect()
				end
			end
		end, { currentCamera })

		return state
	end
}
