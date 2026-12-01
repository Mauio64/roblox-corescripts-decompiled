local Players = game:GetService("Players")

local function getLocalUserId()
	local localPlayer = Players.LocalPlayer

	if localPlayer == nil then
		return nil
	end

	return localPlayer.UserId
end

return getLocalUserId
