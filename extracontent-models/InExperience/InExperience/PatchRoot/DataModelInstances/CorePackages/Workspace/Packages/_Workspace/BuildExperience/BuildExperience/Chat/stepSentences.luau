require(script.Parent.chatTypes)
local thoughtHeading = require(script.Parent.thoughtHeading)

local function normalize(value: string)
	local v = string.lower(value)
	local v2 = string.gsub(v, "[%p%c]", " ")
	local v3 = string.gsub(v2, "%s+", " ")
	return (string.match(v3, "^%s*(.-)%s*$"))
end

local function sameTitle(title: string, title2: string): boolean -- 2 equivalent calls inferred from this helper
	local v = normalize(title)
	return v ~= "" and v == normalize(title2)
end

local function readsAsSameStep(data, data2)
	if (data.isFailed == true) ~= (data2.isFailed == true) then
		return false
	end

	if data.isFallback or data2.isFallback then
		return data.isFallback == data2.isFallback and data.toolKey == data2.toolKey
	end

	return sameTitle(data.title, data2.title) -- inferred equivalent call
end

local function mergeRepeats(items)
	local clones = {}

	for _, item in items do
		local v = clones[#clones]

		if v ~= nil then
			local v2

			if (v.isFailed == true) == (item.isFailed == true) then
				if v.isFallback or item.isFallback then
					if v.isFallback == item.isFallback then
						v2 = v.toolKey == item.toolKey
					else
						v2 = false
					end
				else
					v2 = sameTitle(v.title, item.title) -- inferred equivalent call
				end
			else
				v2 = false
			end

			if v2 then
				if item.isFallback then
					v.title = item.title
				end

				v.itemIndex = item.itemIndex
				v.isThought = item.isThought

				if item.body == nil then
					continue
				end

				local body

				if v.body == nil then
					body = item.body
				else
					body = `{v.body}\n\n{item.body}`
				end

				v.body = body
				continue
			end
		end

		table.insert(clones, table.clone(item))
	end

	return clones
end

local function isActiveCall(item): boolean -- 2 equivalent calls inferred from this helper
	return item.kind == "tool_call" and (item.status == "pending" or item.status == "in_progress" or item.status == nil)
end

local function joinParagraphs(p: string?, p2: string?) -- 4 equivalent calls inferred from this helper
	if p == nil or p == "" then
		return p2
	end

	if p2 == nil or p2 == "" then
		return p
	end

	return `{p}\n\n{p2}`
end

local function groupSteps(items, callback, flag: boolean)
	local result = {}
	local body = nil

	for k, item in items do
		if item.kind == "thought" then
			local splitThought = thoughtHeading.splitThought(item.text)
			local title = splitThought.title

			if title == nil then
				if splitThought.body ~= "" then
					body = joinParagraphs(body, splitThought.body) -- inferred equivalent call
				end
			else
				local v = {
					key = `Step{k}`,
					title = title,
					body = 0,
					isThought = true,
					itemIndex = 0
				}
				local v2

				if splitThought.body ~= "" then
					v2 = splitThought.body
				end

				body = joinParagraphs(body, v2) -- inferred equivalent call
				v.body = body

				v.itemIndex = k
				table.insert(result, v)
				body = nil
			end
		elseif item.kind == "tool_call" then
			if item.status == "failed" then
				table.insert(result, {
					key = `Step{k}`,
					title = callback(item),
					isFailed = true,
					isThought = false,
					itemIndex = k
				})
			else
				local displaySummary = item.displaySummary
				local v = result[#result]

				if displaySummary == nil and v ~= nil and not (v.isFailed or v.isFallback) then
					v.body = joinParagraphs(v.body, body) -- inferred equivalent call
				else
					table.insert(result, {
						key = `Step{k}`,
						title = displaySummary or callback(item),
						body = body,
						isThought = false,
						isFallback = displaySummary == nil,
						toolKey = displaySummary == nil and (item.title or "") or nil,
						itemIndex = k
					})
				end

				body = nil
			end
		end
	end

	local v = result[#result]

	if not flag and body ~= nil and v ~= nil and not v.isFailed then
		v.body = joinParagraphs(v.body, body) -- inferred equivalent call
	end

	return result
end

local function findFirstActiveCallIndex(items)
	for k, item in items do
		if isActiveCall(item) then -- inferred equivalent call
			return k
		end
	end

	return nil
end

local function findRunningStep(list, list2, flag: boolean)
	local item = list[#list]

	if item == nil then
		return nil
	end

	if flag then
		return item
	end

	if not item.isThought then
		return nil
	end

	for i = item.itemIndex + 1, #list2 do
		if list2[i].kind == "tool_call" then
			return nil
		end
	end

	return item
end

local function buildStepRows(list, fn, flag: boolean)
	local v

	if flag then
		for k, item in list do
			if isActiveCall(item) then -- inferred equivalent call
				v = k
				break
			end
		end
	end

	local v2

	if v == nil then
		v2 = list
	else
		v2 = table.move(list, 1, v, 1, {})
	end

	local v3 = mergeRepeats(groupSteps(v2, fn, flag))
	local v4

	if flag then
		local v5 = v ~= nil
		v4 = v3[#v3]

		if v4 == nil then
			v4 = nil
		elseif not v5 then
			if v4.isThought then
				for i = v4.itemIndex + 1, #list do
					if list[i].kind == "tool_call" then
						v4 = nil
						break
					end
				end
			else
				v4 = nil
			end
		end
	end

	local stepRows = {}

	for _, v5 in v3 do
		table.insert(stepRows, {
			key = v5.key,
			title = v5.title,
			body = v5.body,
			isFailed = v5.isFailed,
			isRunning = v5 == v4 or nil
		})
	end

	return stepRows
end

return {
	buildStepRows = buildStepRows,
	hasSteps = function(p): boolean
		return #buildStepRows(p, function(): string
			return ""
		end, false) > 0
	end,
	isActiveCall = isActiveCall
}
