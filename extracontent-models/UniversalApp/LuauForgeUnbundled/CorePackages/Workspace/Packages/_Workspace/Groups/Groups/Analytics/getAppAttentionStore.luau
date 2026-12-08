local AppAttention = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppAttention")

local appAttentionStore = nil

local function getAppAttentionStore()
	if appAttentionStore == nil then
		appAttentionStore = AppAttention.createAppAttentionStore()
	end

	return appAttentionStore
end

return getAppAttentionStore
