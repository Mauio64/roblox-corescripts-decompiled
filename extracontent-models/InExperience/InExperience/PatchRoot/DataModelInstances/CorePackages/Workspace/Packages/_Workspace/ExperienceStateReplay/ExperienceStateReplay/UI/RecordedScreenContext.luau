return {
	start = function(p)
		local viewportSize = nil
		local screenContextReplayingConnection = nil
		local success, result = pcall(function()
			local v = p or game:GetService("ExperienceStateRecordingService")

			if v == nil then
				return
			end

			screenContextReplayingConnection = v.ScreenContextReplaying:Connect(function(rect: Rect, vector2: Vector2, vector2_2: Vector2, _: Vector2, _: Vector2, _: Rect, _: number)
				if typeof(rect) ~= "Rect" or typeof(vector2) ~= "Vector2" or typeof(vector2_2) ~= "Vector2" then
					return
				end

				local v2 = Vector2.new(rect.Width, rect.Height) - vector2 - vector2_2

				if not (v2.X >= 16 and v2.Y >= 16) then
					v2 = nil
				end

				viewportSize = v2
			end)
		end)

		if not success then
			warn("[AIMALIGN] recorded screen context event unavailable: " .. tostring(result))
		end

		local function reset() -- 1 equivalent call inferred from this helper
			viewportSize = nil
		end

		return {
			getViewportSize = function()
				return viewportSize
			end,
			reset = reset,
			stop = function()
				if screenContextReplayingConnection ~= nil then
					screenContextReplayingConnection:Disconnect()
					screenContextReplayingConnection = nil
				end

				reset() -- inferred equivalent call
			end
		}
	end
}
