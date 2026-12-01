local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)

local v = {}
local Pools = {}

function Pools.register(data)
	local pool = data.pool
	local v2 = v[pool]

	if v2 == nil then
		v2 = { view = data.view, specs = {}, names = {}, atomic = false }
		v[pool] = v2
	end

	assert(v2.view == data.view, `{data.name}: Leaves in one pool must share a view`)

	for k, v3 in data.props do
		local spec = v2.specs[k]
		assert(
			spec == nil or spec.delivery == v3.delivery,
			`{data.name}.{k}: Leaves in one pool must deliver a prop the same way`
		)

		v2.specs[k] = spec or v3
	end

	table.insert(v2.names, data.name)
	table.sort(v2.names)
	v2.atomic = v2.atomic or data.split == nil
end

function Pools.get(p)
	return v[p]
end

return Pools
