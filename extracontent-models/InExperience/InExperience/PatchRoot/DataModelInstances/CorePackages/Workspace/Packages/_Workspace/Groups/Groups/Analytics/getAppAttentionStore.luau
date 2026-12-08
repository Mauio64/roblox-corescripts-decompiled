local parent = script:FindFirstAncestor("Groups").Parent

local AppAttention = require(parent.AppAttention)

local appAttentionStore = nil

local function getAppAttentionStore()
	if appAttentionStore == nil then
		appAttentionStore = AppAttention.createAppAttentionStore()
	end

	return appAttentionStore
end

return getAppAttentionStore
