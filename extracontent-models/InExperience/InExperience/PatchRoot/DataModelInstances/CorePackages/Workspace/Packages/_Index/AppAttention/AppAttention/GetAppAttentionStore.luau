local parent = script:FindFirstAncestor("AppAttention").Parent
local Signals = require(parent.Signals)
local createAppAttentionStore = require(script.Parent.createAppAttentionStore)

return Signals.createComputed(function(_)
	return createAppAttentionStore()
end)
