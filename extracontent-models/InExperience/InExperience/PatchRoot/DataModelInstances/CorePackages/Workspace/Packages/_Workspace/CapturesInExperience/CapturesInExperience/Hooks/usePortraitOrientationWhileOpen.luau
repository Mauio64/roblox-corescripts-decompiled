local Players = game:GetService("Players")

local parent = script.Parent.Parent.Parent

local React = require(parent.React)

local Portrait = Enum.ScreenOrientation.Portrait
local Sensor = Enum.ScreenOrientation.Sensor

return function(flag: boolean, p)
	React.useEffect(function()
		if not flag then
			return
		end

		local localPlayer = Players.LocalPlayer
		local v = p

		if not v then
			if localPlayer then
				v = localPlayer:FindFirstChildOfClass("PlayerGui")
			else
				v = nil
			end
		end

		if v == nil then
			return
		end

		local screenOrientation2 = v.ScreenOrientation
		local v2

		if
			v.CurrentScreenOrientation == Portrait
			and screenOrientation2 ~= Portrait
			and screenOrientation2 ~= Sensor
		then
			v2 = screenOrientation2
			screenOrientation2 = Portrait
		else
			v2 = nil
		end

		local v3 = false
		local count = 0
		local v4 = 0

		local screenOrientationChangedConnection = v:GetPropertyChangedSignal("ScreenOrientation"):Connect(function()
			local screenOrientation = v.ScreenOrientation

			if v3 or screenOrientation == Portrait then
				return
			end

			if screenOrientation ~= v2 then
				screenOrientation2 = screenOrientation
				v2 = nil
			end

			local now = os.clock()

			if now - v4 > 1 then
				v4 = now
				count = 0
			end

			if count >= 3 then
				v3 = true
				return
			end

			count += 1
			v.ScreenOrientation = Portrait
		end)

		v.ScreenOrientation = Portrait

		return function()
			screenOrientationChangedConnection:Disconnect()

			if not v3 and v.ScreenOrientation == Portrait then
				v.ScreenOrientation = screenOrientation2
			end
		end
	end, { flag, p })
end
