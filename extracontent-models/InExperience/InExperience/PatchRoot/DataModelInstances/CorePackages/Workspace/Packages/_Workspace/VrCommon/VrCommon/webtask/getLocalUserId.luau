local Players = game:GetService("Players")

local function getLocalUserId(p)
	local localPlayer = (p or Players).LocalPlayer

	if localPlayer and localPlayer.UserId > 0 then
		return localPlayer.UserId
	end

	return nil
end

return getLocalUserId
