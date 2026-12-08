local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppAttention/Signals")
local createAppAttentionStore = require("@game/CorePackages/Workspace/Packages/_Index/AppAttention/AppAttention/createAppAttentionStore")

return Signals.createComputed(function(p2)
	return createAppAttentionStore()
end)
