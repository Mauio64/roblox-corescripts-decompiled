local FFlagBuildExperienceTurnWorkTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTurnWorkTelemetry")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local thoughtHeading = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/thoughtHeading")

local function normalize(value)
	local v5 = string.lower(value)
	local v6 = string.gsub(v5, "[%p%c]", " ")
	local v7 = string.gsub(v6, "%s+", " ")
	return string.match(v7, "^%s*(.-)%s*$")
end

local function readsAsSameStep(data, item): boolean
	if
		data.localTool ~= nil
		or item.localTool ~= nil
		or (data.isFailed == true) ~= (item.isFailed == true)
	then
		return false
	end

	if data.isFallback or item.isFallback then
		return data.isFallback == item.isFallback and data.toolKey == item.toolKey
	else
		local title = data.title
		local title2 = item.title
		local v5 = normalize(title)
		return v5 ~= "" and v5 == normalize(title2)
	end
end

local function mergeRepeats(items)
	local clones = {}

	for k, item in items do
		local v5 = clones[#clones]

		if v5 == nil or not readsAsSameStep(v5, item) then
			table.insert(clones, table.clone(item))
		else
			if item.isFallback then
				v5.title = item.title
			end

			v5.hasActiveCall = v5.hasActiveCall == true or item.hasActiveCall == true

			if item.body ~= nil then
				local v6 = if v5.body == nil then item.body else `{v5.body}\n\n{item.body}`
				v5.body = v6
			end
		end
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

local function groupSteps(items, callback, p2, p3)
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
					titleSource = FFlagBuildExperienceTurnWorkTelemetry and "heading" or nil,
					body = 0
				}

				local body = if splitThought.body ~= "" then splitThought.body else nil

				if v5 == nil or v5 == "" then
					v5 = body
				elseif body ~= nil and body ~= "" then
					v5 = `{v5}\n\n{body}`
				end

				v6.body = v5
				table.insert(result, v6)
				v5 = nil
			end
		elseif item.kind == "tool_call" then
			local v6 = if p3 ~= nil then p3[item.toolCallId] else nil

			if item.status == "failed" then
				table.insert(result, {
					key = `Step{k}`,
					title = callback(item),
					titleSource = FFlagBuildExperienceTurnWorkTelemetry and "failed" or nil,
					isFailed = true,
					localTool = v6
				})
			else
				local displaySummary = item.displaySummary
				local v7 = result[#result]

				if v6 == nil then
					if
						displaySummary == nil
						and v7 ~= nil
						and not v7.isFailed
						and not v7.isFallback
						and v7.localTool == nil
					then
						local v8 = v7.body

						if v8 == nil or v8 == "" then
							v8 = v5
						elseif v5 ~= nil and v5 ~= "" then
							v8 = `{v8}\n\n{v5}`
						end

						v7.body = v8
						local v9

						if v7.hasActiveCall == true then
							v9 = true
						elseif item.kind == "tool_call" then
							v9 = item.status == "pending"
								or item.status == "in_progress"
								or item.status == nil
						else
							v9 = false
						end

						v7.hasActiveCall = v9
					else
						local v8 = {
							key = `Step{k}`,
							title = displaySummary or callback(item),
							titleSource = FFlagBuildExperienceTurnWorkTelemetry and (displaySummary == nil and "fallback" or "summary") or nil,
							body = v5,
							isFallback = displaySummary == nil,
							toolKey = displaySummary == nil and (item.title or "") or nil,
							hasActiveCall = item.kind == "tool_call" and (item.status == "pending" or item.status == "in_progress" or item.status == nil)
						}
						table.insert(result, v8)
					end
				else
					table.insert(result, {
						key = `Step{k}`,
						title = displaySummary or callback(item),
						titleSource = FFlagBuildExperienceTurnWorkTelemetry and "askedUser" or nil,
						body = v5,
						hasActiveCall = v6.isWaiting,
						localTool = v6
					})
				end

				v5 = nil
			end
		end
	end

	local v6 = nil

	for i = #result, 1, -1 do
		if result[i].localTool == nil then
			v6 = result[i]
			break
		end
	end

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

local function buildStepRows(p2, fn, p3, p4, p5, callback)
	local v5 = mergeRepeats(groupSteps(p2, fn, p3 and p4 ~= true, p5))

	local stepRows = {}

	for k, v6 in v5 do
		local v7 = p3 and not v6.isFailed and v6.hasActiveCall == true
		local localTool = v6.localTool
		local v8 = if not (localTool == nil or callback == nil) then callback(localTool) else nil
		local v9 = {
			key = v6.key,
			title = v6.title,
			titleSource = v6.titleSource,
			toolKey = 0,
			body = 0,
			markdown = 0,
			answers = 0,
			isFailed = 0,
			isRunning = 0
		}
		local v10 = if FFlagBuildExperienceTurnWorkTelemetry then v6.toolKey else nil
		v9.toolKey = v10
		local v11 = v6.body
		local text = if v8 ~= nil then v8.text else nil

		if v11 == nil or v11 == "" then
			v11 = text
		elseif text ~= nil and text ~= "" then
			v11 = `{v11}\n\n{text}`
		end

		v9.body = v11
		local v12 = if v8 ~= nil then v8.markdown else nil
		v9.markdown = v12
		local v13 = if localTool ~= nil then localTool.answers else nil
		v9.answers = v13
		v9.isFailed = v6.isFailed
		v9.isRunning = v7 and true or nil
		table.insert(stepRows, v9)
	end

	return stepRows
end

return {
	sameTitle = function(p2, p3): boolean
		local v5 = normalize(p2)
		return v5 ~= "" and v5 == normalize(p3)
	end,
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
