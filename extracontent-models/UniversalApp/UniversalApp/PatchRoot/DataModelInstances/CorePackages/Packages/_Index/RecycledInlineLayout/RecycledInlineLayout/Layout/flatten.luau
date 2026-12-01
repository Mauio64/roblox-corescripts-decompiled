local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)
local isElement = require(RecycledInlineLayout.Definitions.isElement)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)

local function inheritProps(item, list)
	local clone = table.clone(item.props)

	for i = #list, 1, -1 do
		local item2 = list[i]

		for _, v in item2.definition.inherit do
			if clone[v] == nil and item.definition.props[v] ~= nil then
				clone[v] = item2.props[v]
			end
		end
	end

	return clone
end

local function resolveLayoutProps(definition, p, callback)
	for k, v in definition.props do
		if v.layout ~= "none" and p[k] ~= nil then
			p[k] = callback(p[k])
		end
	end
end

local function flatten(p, p2)
	local result = {}
	local function visit(items, p3: string?, spans)
		for k, item in items do
			if isElement(item) then
				if item.type == "HardBreak" then
					table.insert(result, item)
				else
					local key = item.key or tostring(k)

					if p3 then
						key = `{p3}.{key}`
					end

					if item.type == "Span" then
						local clone = table.clone(spans)
						table.insert(
							clone,
							table.freeze({
								key = key,
								definition = item.definition,
								props = item.props
							})
						)
						visit(item.children, key, clone)
					else
						local props = inheritProps(item, spans)
						resolveLayoutProps(item.definition, props, p2)
						table.insert(result, {
							type = "Leaf",
							key = key,
							definition = item.definition,
							props = props,
							spans = spans
						})
					end
				end
			else
				local v

				if p3 then
					v = `{p3}.{k}`
				else
					v = tostring(k)
				end

				warnOnce(`RecycledInlineLayout: element {v} isn't a RecycledInlineLayout Element, so it's skipped. Build Elements with its Leaf and Span constructors, such as Text and Link: the old InlineLayout's elements can't be mixed in.`)
			end
		end
	end

	visit(p, nil, {})
	return result
end

return flatten
