local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

require(RecycledInlineLayout.Types)
require(RecycledInlineLayout.Layout.flatten)
local merge = require(RecycledInlineLayout.Layout.merge)

local function sizeOf(p, p2, p3) -- 2 equivalent calls inferred from this helper
	local definition = p.definition

	if definition.split ~= nil or p3.reportedSize == nil then
		return definition.measure(p2, p3)
	end

	local reportedSize = p3.reportedSize(p.key, p2)

	if reportedSize == nil then
		return definition.measure(p2, p3)
	end

	return reportedSize
end

local function closeRow(p, p2)
	local total = 0

	for _, v in p.pending do
		total += v.size.X
	end

	p.rawWidth = total
	local v = p.pending[#p.pending]

	if v ~= nil and v.leaf.definition.trimEnd ~= nil then
		local trimEnd = v.leaf.definition.trimEnd(v.props)

		if trimEnd ~= v.props then
			v.props = trimEnd
			v.size = sizeOf(v.leaf, trimEnd, p2) -- inferred equivalent call
		end
	end

	local total2 = 0
	local maxY = 0

	for _, v2 in p.pending do
		total2 += v2.size.X
		maxY = math.max(maxY, v2.size.Y)
	end

	p.width = total2
	p.height = maxY
end

local function alignOffset(horizontalAlignment, p: number, width: number) -- 1 equivalent call inferred from this helper
	if horizontalAlignment == Enum.HorizontalAlignment.Center then
		return (p - width) / 2
	end

	if horizontalAlignment == Enum.HorizontalAlignment.Right then
		return p - width
	end

	return 0
end

local function breakIntoRows(list, p: number, p2)
	local rows = {}
	local v = { pending = 0, width = 0, height = 0, rawWidth = 0 }
	v.pending = {}
	local wrapped = false
	local v2 = p
	local v3 = false

	local v4 = #list * 16 + 1000

	local function flushRow(flag: boolean)
		closeRow(v, p2)
		table.insert(rows, v)
		v = { pending = {}, width = 0, height = 0, rawWidth = 0 }
		v2 = p
		v3 = flag
		wrapped = wrapped or flag
	end

	local function push(item, props, size: Vector2, p3: number) -- 4 equivalent calls inferred from this helper
		table.insert(v.pending, { leaf = item, props = props, size = size, index = p3 })
		v2 -= size.X
	end

	local count = 0

	for _, item in list do
		if item.type == "HardBreak" then
			flushRow(false)
		else
			local definition = item.definition
			local v5 = item.props
			local count2 = 0

			while v5 ~= nil and count < v4 do
				count += 1

				if #v.pending == 0 and v3 and definition.trimStart ~= nil then
					v5 = definition.trimStart(v5)

					if v5 == nil then
						break
					end
				end

				local size = sizeOf(item, v5, p2) -- inferred equivalent call

				if size.X <= v2 then
					push(item, v5, size, count2 + 1) -- inferred equivalent call
					break
				else
					local v6, definition2, v7

					if definition.split == nil then
						if #v.pending == 0 then
							if definition.split == nil or not definition.canForceSplit then
								v6 = v5
								v5 = nil
							else
								v6, v5 = definition.split(v5, v2, true, p2)
							end

							count2 += 1
							definition2 = item.definition

							if definition2.split == nil and p2.reportedSize ~= nil then
								v7 = p2.reportedSize(item.key, v6)

								if v7 == nil then
									v7 = definition2.measure(v6, p2)
								end
							else
								v7 = definition2.measure(v6, p2)
							end

							push(item, v6, v7, count2) -- inferred equivalent call
						end

						flushRow(true)
					else
						local parts, v8 = definition.split(v5, v2, false, p2)
						local measured = definition.measure(parts, p2)

						if v8 == nil or not (measured.X <= v2) then
							if #v.pending == 0 then
								if definition.split == nil or not definition.canForceSplit then
									v6 = v5
									v5 = nil
								else
									v6, v5 = definition.split(v5, v2, true, p2)
								end

								count2 += 1
								definition2 = item.definition

								if definition2.split == nil and p2.reportedSize ~= nil then
									v7 = p2.reportedSize(item.key, v6)

									if v7 == nil then
										v7 = definition2.measure(v6, p2)
									end
								else
									v7 = definition2.measure(v6, p2)
								end

								push(item, v6, v7, count2) -- inferred equivalent call
							end

							flushRow(true)
						else
							count2 += 1
							push(item, parts, measured, count2) -- inferred equivalent call
							flushRow(true)
							v5 = v8
						end
					end
				end
			end
		end
	end

	if #v.pending > 0 then
		closeRow(v, p2)
		table.insert(rows, v)
	end

	return { rows = rows, wrapped = wrapped }
end

local function layout(p, p2: number, data, p3)
	local horizontalAlignment = data.HorizontalAlignment or Enum.HorizontalAlignment.Left
	local verticalPadding = data.VerticalPadding or 0
	local v = not (p2 > 0) and { rows = {}, wrapped = false } or breakIntoRows(p, p2, p3)
	local rows = v.rows

	if data.mergeText then
		for _, row in rows do
			row.pending = merge(row.pending, p3)
			local total = 0

			for _, v2 in row.pending do
				total += v2.size.X
			end

			row.width = total
		end
	end

	local maxWidth = 0
	local maxRawWidth = 0

	for _, row in rows do
		maxWidth = math.max(maxWidth, row.width)
		maxRawWidth = math.max(maxRawWidth, row.rawWidth)
	end

	if data.fitContent then
		p2 = maxWidth
	end

	local total = 0
	local leafEntries = {}

	local v2 = {}
	local v3 = {}

	for k, row in rows do
		if k > 1 then
			total += verticalPadding
		end

		local v4 = alignOffset(horizontalAlignment, p2, row.width) -- inferred equivalent call
		local v5 = {}
		local spans = {}

		for _, v6 in row.pending do
			local vector2 = Vector2.new(v4, total + (row.height - v6.size.Y) / 2)
			table.insert(leafEntries, {
				key = `{v6.leaf.key}#{v6.index}`,
				leafKey = v6.leaf.key,
				definition = v6.leaf.definition,
				props = v6.props,
				spans = v6.leaf.spans,
				position = vector2,
				size = v6.size
			})

			local members = v6.members or { v6 }
			local v7 = not v6.members and 1 or v6.size.X / math.max(v6.membersWidth or 1, 1)
			local minX = v4

			for _, member in members do
				local v8 = member.size.X * v7

				for _, span in member.leaf.spans do
					if span.definition.decoration == nil then
						continue
					end

					local v9 = v5[span.key]

					if v9 == nil then
						v5[span.key] = {
							minX = minX,
							maxX = minX + v8
						}
						table.insert(spans, span)
					else
						v9.maxX = minX + v8
					end
				end

				minX += v8
			end

			v4 += v6.size.X
		end

		for _, span in spans do
			local v6 = v5[span.key]
			local v7 = v2[span.key]

			if v7 == nil then
				v7 = { span = span, rows = {} }
				v2[span.key] = v7
				table.insert(v3, span.key)
			end

			table.insert(v7.rows, {
				position = Vector2.new(v6.minX, total),
				size = Vector2.new(v6.maxX - v6.minX, row.height)
			})
		end

		total += row.height
	end

	local decorations = {}

	for _, v4 in v3 do
		local v5 = v2[v4]
		local decoration = v5.span.definition.decoration
		local minX = 1e999
		local minY = 1e999
		local maxValue = -1e999
		local maxValue2 = -1e999

		for _, row in v5.rows do
			minX = math.min(minX, row.position.X)
			minY = math.min(minY, row.position.Y)
			maxValue = math.max(maxValue, row.position.X + row.size.X)
			maxValue2 = math.max(maxValue2, row.position.Y + row.size.Y)
		end

		local vector2 = Vector2.new(minX, minY)
		local rows2 = table.create(#v5.rows)

		for k, row in v5.rows do
			rows2[k] = {
				position = row.position - vector2,
				size = row.size
			}
		end

		table.insert(decorations, {
			key = v4,
			span = v5.span,
			definition = decoration,
			position = vector2,
			size = Vector2.new(maxValue - minX, maxValue2 - minY),
			rows = rows2
		})
	end

	return {
		fragments = leafEntries,
		decorations = decorations,
		height = total,
		contentWidth = maxWidth,
		wrapped = v.wrapped,
		naturalWidth = maxRawWidth
	}
end

return layout
