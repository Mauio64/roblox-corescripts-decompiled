require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local thoughtHeading = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading")

local function normalize(value)
	local v5 = string.lower(value)
	local v6 = string.gsub(v5, "[%p%c]", " ")
	local v7 = string.gsub(v6, "%s+", " ")
	return string.match(v7, "^%s*(.-)%s*$")
end

local function sameTitle(p2, p3): boolean
	local v5 = normalize(p2)
	return v5 ~= "" and v5 == normalize(p3)
end

local function readsAsSameStep(data, data2): boolean
	if (data.isFailed == true) ~= (data2.isFailed == true) then
		return false
	end

	if data.isFallback or data2.isFallback then
		return data.isFallback == data2.isFallback and data.toolKey == data2.toolKey
	else
		local title = data.title
		local title2 = data2.title
		local v5 = normalize(title)
		return v5 ~= "" and v5 == normalize(title2)
	end
end

local function mergeRepeats(items)
	local clones = {}

	for k, item in items do
		local v5 = clones[#clones]

		if v5 ~= nil then
			local v6

			if (v5.isFailed == true) == (item.isFailed == true) then
				if v5.isFallback or item.isFallback then
					v6 = v5.isFallback == item.isFallback and v5.toolKey == item.toolKey
				else
					local title = v5.title
					local title2 = item.title
					local v7 = normalize(title)
					v6 = not (v7 == "") and v7 == normalize(title2)
				end
			else
				v6 = false
			end

			if v6 then
				if item.isFallback then
					v5.title = item.title
				end

				v5.itemIndex = item.itemIndex
				v5.isThought = item.isThought

				if item.body == nil then
					continue
				end

				local v7 = if v5.body == nil then item.body else `{v5.body}\n\n{item.body}`
				v5.body = v7
				continue
			end
		end

		table.insert(clones, table.clone(item))
	end

	return clones
end

local function joinParagraphs(p2, p3)
	if p2 == nil or p2 == "" then
		return p3
	end

	if p3 == nil or p3 == "" then
		return p2
	end

	return `{p2}\n\n{p3}`
end

local function groupSteps(items, callback, p2)
	local result = {}
	local v5 = nil

	for k, item in items do
		if item.kind == "thought" then
			local splitThought = thoughtHeading.splitThought(item.text)
			local title = splitThought.title

			if title == nil then
				if splitThought.body ~= "" then
					local body = splitThought.body

					if v5 == nil or v5 == "" then
						v5 = body
					elseif body ~= nil and body ~= "" then
						v5 = `{v5}\n\n{body}`
					end
				end
			else
				local v6 = {
					key = `Step{k}`,
					title = title,
					body = 0,
					isThought = true,
					itemIndex = 0
				}

				local body = if splitThought.body ~= "" then splitThought.body else nil

				if v5 == nil or v5 == "" then
					v5 = body
				elseif body ~= nil and body ~= "" then
					v5 = `{v5}\n\n{body}`
				end

				v6.body = v5

				v6.itemIndex = k
				table.insert(result, v6)
				v5 = nil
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
				local v6 = result[#result]

				if displaySummary == nil and v6 ~= nil and not (v6.isFailed or v6.isFallback) then
					local v7 = v6.body

					if v7 == nil or v7 == "" then
						v7 = v5
					elseif v5 ~= nil and v5 ~= "" then
						v7 = `{v7}\n\n{v5}`
					end

					v6.body = v7
				else
					table.insert(result, {
						key = `Step{k}`,
						title = displaySummary or callback(item),
						body = v5,
						isThought = false,
						isFallback = displaySummary == nil,
						toolKey = displaySummary == nil and (item.title or "") or nil,
						itemIndex = k
					})
				end

				v5 = nil
			end
		end
	end

	local v6 = result[#result]

	if p2 or v5 == nil or v6 == nil or v6.isFailed then
		return result
	end

	local v7 = v6.body

	if v7 == nil or v7 == "" then
		v7 = v5
	elseif v5 ~= nil and v5 ~= "" then
		v7 = `{v7}\n\n{v5}`
	end

	v6.body = v7

	return result
end

local function findFirstActiveCallIndex(items)
	for k, item in items do
		local v5

		if item.kind == "tool_call" then
			v5 = item.status == "pending" or item.status == "in_progress" or item.status == nil
		else
			v5 = false
		end

		if v5 then
			return k
		end
	end

	return nil
end

local function findRunningStep(list, list2, p2)
	local item = list[#list]

	if item == nil then
		return nil
	end

	if p2 then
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

local function buildStepRows(list, fn, p2)
	local v5

	if p2 then
		for k, item in list do
			local v7

			if item.kind == "tool_call" then
				v7 = item.status == "pending" or item.status == "in_progress" or item.status == nil
			else
				v7 = false
			end

			if v7 then
				v5 = k
				break
			end
		end
	end

	local v6 = if v5 == nil then list else table.move(list, 1, v5, 1, {})

	local v7 = mergeRepeats(groupSteps(v6, fn, p2))
	local v8

	if p2 then
		local v9 = v5 ~= nil
		v8 = v7[#v7]

		if v8 == nil then
			v8 = nil
		elseif not v9 then
			if v8.isThought then
				for i = v8.itemIndex + 1, #list do
					if list[i].kind == "tool_call" then
						v8 = nil
						break
					end
				end
			else
				v8 = nil
			end
		end
	end

	local stepRows = {}

	for k, v9 in v7 do
		table.insert(stepRows, {
			key = v9.key,
			title = v9.title,
			body = v9.body,
			isFailed = v9.isFailed,
			isRunning = v9 == v8 or nil
		})
	end

	return stepRows
end

return {
	buildStepRows = buildStepRows,
	hasSteps = function(p2): boolean
		return #buildStepRows(p2, function(): string
			return ""
		end, false) > 0
	end,
	isActiveCall = function(p2): boolean
		return p2.kind == "tool_call"
			and (p2.status == "pending" or p2.status == "in_progress" or p2.status == nil)
	end
}
