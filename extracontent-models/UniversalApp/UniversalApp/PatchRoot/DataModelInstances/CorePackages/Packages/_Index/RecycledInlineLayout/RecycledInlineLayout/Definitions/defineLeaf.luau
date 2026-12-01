local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)
require(RecycledInlineLayout.Types)
local Elements = require(RecycledInlineLayout.Definitions.Elements)
local pools = require(RecycledInlineLayout.Definitions.pools)

local function defineLeaf(data)
	assert(type(data.measure) == "function", `{data.name}: measure is required`)
	local normalized = PropSpec.normalize(data.name, data.props)

	for k, v in normalized do
		assert(v.layout ~= "split" or data.split ~= nil, `{data.name}.{k}: a split prop needs split`)
	end

	local frozen = table.freeze({
		type = "LeafDefinition",
		name = data.name,
		view = data.view,
		props = normalized,
		measure = data.measure,
		split = data.split,
		canForceSplit = data.canForceSplit == true,
		trimStart = data.trimStart,
		trimEnd = data.trimEnd,
		merge = data.merge,
		pool = data.pool
	})

	if data.pool ~= nil then
		pools.register(frozen)
	end

	local function construct(p)
		return Elements.createLeafElement(frozen, p)
	end

	return construct, frozen
end

return defineLeaf
