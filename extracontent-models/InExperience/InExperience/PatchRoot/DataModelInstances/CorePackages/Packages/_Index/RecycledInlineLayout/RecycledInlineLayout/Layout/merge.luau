local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
require(RecycledInlineLayout.Types)

local object = setmetatable({}, { __mode = "k" })

local function styleNames(definition)
	local result = object[definition]

	if result ~= nil then
		return result
	end

	result = {}

	for k, v in definition.props do
		if v.layout == "none" and v.delivery == "binding" then
			table.insert(result, k)
		end
	end

	table.sort(result)
	object[definition] = result

	return result
end

local function runKind(p)
	local v = nil

	for _, v2 in styleNames(p.leaf.definition) do
		local kind = Reactive.kindOf(p.props[v2])

		if kind == nil then
			continue
		end

		if v ~= nil and v ~= kind then
			return false
		end

		v = kind
	end

	return v
end

local function canJoin(item, p, merge, labelKey, p2)
	if p.leaf.definition ~= item.leaf.definition or p.props.testId ~= nil or not merge.canMerge(p.props) then
		return false, p2
	end

	if merge.labelKey(p.props) ~= labelKey then
		return false, p2
	end

	local v = runKind(p)

	if v == false or p2 ~= nil and v ~= nil and v ~= p2 then
		return false, p2
	end

	local v2 = true

	if p2 == nil then
		return true, v
	end

	return v2, p2
end

local function allShare(list, sharedOnly): boolean
	local props = list[1].leaf.definition.props

	for _, item in sharedOnly do
		local v = list[1].props[item]

		for i = 2, #list do
			local v2 = list[i].props[item]

			if Reactive.kindOf(v) == nil and Reactive.kindOf(v2) == nil then
				if not props[item].equals(v, v2) then
					return false
				end
			elseif not rawequal(v, v2) then
				return false
			end
		end
	end

	return true
end

local function snapshot(props, items) -- 1 equivalent call inferred from this helper
	local clone = table.clone(props)

	for _, item in items do
		clone[item] = Reactive.peek(clone[item])
	end

	return clone
end

local function combine(members, merge, p, p2)
	local item = members[1]
	local v = styleNames(item.leaf.definition)
	local v2 = table.create(#members)
	local total = 0
	local maxY = 0

	for k, item2 in members do
		v2[k] = snapshot(item2.props, v) -- inferred equivalent call
		total += item2.size.X
		maxY = math.max(maxY, item2.size.Y)
	end

	local base = merge.base(v2)

	local sharedOnly = merge.sharedOnly
	local set = {}

	if sharedOnly ~= nil then
		local v3 = allShare(members, sharedOnly)

		for _, v4 in sharedOnly do
			if v3 then
				set[v4] = true
			else
				base[v4] = nil
			end
		end
	end

	local clone = table.clone(base)

	local v3 = {}
	local v4 = {}

	for _, v5 in v do
		local v6 = item.props[v5]
		local v7 = true

		for i = 2, #members do
			if not rawequal(members[i].props[v5], v6) then
				v7 = false
				break
			end
		end

		if set[v5] then
			v7 = true
		elseif sharedOnly ~= nil and table.find(sharedOnly, v5) ~= nil then
			v7 = false
		end

		if v7 and (Reactive.kindOf(v6) == nil or merge.label.props[v5] ~= nil) then
			if Reactive.kindOf(v6) ~= nil then
				clone[v5] = v6
			end
		else
			for k, item2 in members do
				local v8 = item2.props[v5]

				if Reactive.kindOf(v8) == nil then
					continue
				end

				v3[k] = v3[k] or {}
				v3[k][v5] = true
				v4[`{k}.{v5}`] = v8
			end
		end
	end

	local function build(p3)
		local v5 = table.create(#members)

		for k, clone2 in v2 do
			if p3 ~= nil and v3[k] ~= nil then
				clone2 = table.clone(clone2)

				for k2 in v3[k] do
					clone2[k2] = p3[`{k}.{k2}`]
				end
			end

			v5[k] = merge.markup(clone2, base)
		end

		return table.concat(v5)
	end

	local clone2 = table.clone(base)
	local v5 = table.create(#members)

	for k, v6 in v2 do
		v5[k] = merge.markup(v6, base)
	end

	clone2.Markup = table.concat(v5)

	local measured = merge.label.measure(clone2, p)
	local markup

	if next(v4) == nil then
		markup = clone2.Markup
	else
		markup = Reactive.combine(p2, v4, build)
	end

	clone.Markup = markup

	return {
		leaf = {
			type = "Leaf",
			key = `{item.leaf.key}~merged`,
			definition = merge.label,
			props = clone,
			spans = {}
		},
		props = clone,
		size = Vector2.new(math.max(total, measured.X), maxY),
		index = item.index,
		members = members,
		membersWidth = total
	}
end

local function mergeRow(list, p)
	local v = 1
	local result = {}

	while v <= #list do
		local item = list[v]
		local merge = item.leaf.definition.merge

		local v2 = nil
		local v3

		if merge == nil then
			v3 = false
		else
			v3 = runKind(item)
		end

		local v4

		if merge == nil or v3 == false or item.props.testId ~= nil or not merge.canMerge(item.props) then
			v4 = v
		else
			local labelKey = merge.labelKey(item.props)
			v2 = v3
			v4 = v

			while v4 < #list do
				local v5, v6 = canJoin(item, list[v4 + 1], merge, labelKey, v2)

				if not v5 then
					break
				end

				v4 += 1
				v2 = v6
			end
		end

		if v < v4 then
			table.insert(result, combine(table.move(list, v, v4, 1, {}), merge, p, v2))
		else
			table.insert(result, item)
		end

		v = v4 + 1
	end

	return result
end

return mergeRow
