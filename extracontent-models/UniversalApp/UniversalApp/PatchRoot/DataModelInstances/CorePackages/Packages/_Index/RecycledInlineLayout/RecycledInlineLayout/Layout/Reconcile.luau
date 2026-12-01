local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)
require(RecycledInlineLayout.Layout.flatten)

local function sameSpans(spans, spans2): boolean
	if #spans ~= #spans2 then
		return false
	end

	for k, item in spans do
		local item2 = spans2[k]

		if item.key ~= item2.key or item.definition ~= item2.definition then
			return false
		end
	end

	return true
end

local function leafNeedsRelayout(data, data2): boolean
	if data.key ~= data2.key or data.definition ~= data2.definition or not sameSpans(data.spans, data2.spans) then
		return true
	end

	for k, v in data2.definition.props do
		if v.layout ~= "none" and not v.equals(data.props[k], data2.props[k]) then
			return true
		end
	end

	return false
end

local function needsRelayout(list, list2): boolean
	if #list ~= #list2 then
		return true
	end

	for k, item in list2 do
		local item2 = list[k]

		if item.type ~= item2.type or item.type == "Leaf" and leafNeedsRelayout(item2, item) then
			return true
		end
	end

	return false
end

local function propsMatch(props, props2, props3): boolean
	for k, item in props do
		if item.delivery == "callback" then
			if (props2[k] == nil) ~= (props3[k] == nil) then
				return false
			end
		elseif not item.equals(props2[k], props3[k]) then
			return false
		end
	end

	return true
end

local Reconcile = {}
Reconcile.needsRelayout = needsRelayout

function Reconcile.sameContent(p, items): boolean
	if needsRelayout(p, items) then
		return false
	end

	for k, item in items do
		if item.type ~= "Leaf" then
			continue
		end

		local v = p[k]

		if not propsMatch(item.definition.props, v.props, item.props) then
			return false
		end

		for k2, span in item.spans do
			local span2 = v.spans[k2]

			if span2.props ~= span.props and not propsMatch(span.definition.props, span2.props, span.props) then
				return false
			end
		end
	end

	return true
end

function Reconcile.rebind(data, items)
	local v = {}
	local spans = {}

	for _, item in items do
		if item.type ~= "Leaf" then
			continue
		end

		v[item.key] = item

		for _, span in item.spans do
			spans[span.key] = span
		end
	end

	local clones = table.create(#data.fragments)

	for k, fragment in data.fragments do
		local v2 = v[fragment.leafKey]

		assert(v2 ~= nil, `Reconcile.rebind: no Leaf for Fragment {fragment.key}; a merged layout can't be rebound`)
		local clone = table.clone(v2.props)

		for k2, v3 in v2.definition.props do
			if v3.layout == "split" then
				clone[k2] = fragment.props[k2]
			end
		end

		local clone2 = table.clone(fragment)
		clone2.props = clone
		clone2.spans = v2.spans
		clones[k] = clone2
	end

	local clones2 = table.create(#data.decorations)

	for k, decoration in data.decorations do
		local clone = table.clone(decoration)
		clone.span = spans[decoration.span.key]
		clones2[k] = clone
	end

	return {
		fragments = clones,
		decorations = clones2,
		height = data.height,
		contentWidth = data.contentWidth,
		wrapped = data.wrapped,
		naturalWidth = data.naturalWidth
	}
end

return Reconcile
