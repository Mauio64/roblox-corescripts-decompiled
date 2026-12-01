local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)

local v = _G.__DEV__ and true or false

local object = setmetatable({}, { __mode = "k" })

local function warnUndeclared(data, items)
	local inherit = data.inherit

	for k in items do
		if data.props[k] ~= nil or inherit and table.find(inherit, k) then
			continue
		end

		local v2 = object[data]

		if v2 == nil then
			v2 = {}
			object[data] = v2
		end

		if v2[k] then
			continue
		end

		v2[k] = true
		warn(`RecycledInlineLayout: {data.name} has no prop "{k}", so it's ignored`)
	end
end

local function splitKey(p)
	if p == nil then
		return nil, table.freeze({})
	end

	local key = p.key

	if key == nil then
		return nil, table.freeze(table.clone(p))
	end

	local clone = table.clone(p)
	clone.key = nil
	return tostring(key), table.freeze(clone)
end

local Elements = {}

function Elements.createLeafElement(definition, p)
	local v2, props = splitKey(p)

	if v then
		warnUndeclared(definition, props)
	end

	return table.freeze({ type = "Leaf", definition = definition, key = v2, props = props })
end

function Elements.createSpanElement(definition, p, options)
	local v2, props = splitKey(p)

	if v then
		warnUndeclared(definition, props)
	end

	return table.freeze({
		type = "Span",
		definition = definition,
		key = v2,
		props = props,
		children = table.freeze(table.clone(options or {}))
	})
end

return Elements
