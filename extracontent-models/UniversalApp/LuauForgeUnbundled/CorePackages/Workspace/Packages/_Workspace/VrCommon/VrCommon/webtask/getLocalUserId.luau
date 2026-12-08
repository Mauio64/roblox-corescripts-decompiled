local Players = game:GetService("Players")

local function getLocalUserId(p2)
	local localPlayer = (p2 or Players).LocalPlayer

	if localPlayer and localPlayer.UserId > 0 then
		return localPlayer.UserId
	end

	return nil
end

return getLocalUserId
