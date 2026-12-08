local v = {}

local v2 = {}

local v3 = {}

local function add(p, p2: string, p3) -- 3 equivalent calls inferred from this helper
	local v4 = p[p2]

	if not v4 then
		v4 = {}
		p[p2] = v4
	end

	table.insert(v4, p3)
	return function()
		local index = table.find(v4, p3)

		if index then
			table.remove(v4, index)
		end

		if #v4 == 0 and p[p2] == v4 then
			p[p2] = nil
		end
	end
end

local function latest(p, p2: string?) -- 4 equivalent calls inferred from this helper
	local v4

	if p2 then
		v4 = p[p2]
	end

	if v4 then
		return v4[#v4]
	end

	return nil
end

local function linkedHandler(p: string?)
	local v4

	if p then
		v4 = v2[p]
	end

	if not v4 then
		return nil
	end

	for i = #v4, 1, -1 do
		local selected = latest(v, v4[i]) -- inferred equivalent call

		if selected then
			return selected
		end
	end

	return nil
end

local GroupSidebarActions = {}

function GroupSidebarActions.register(p: string, callback)
	return add(v, p, callback) -- inferred equivalent call
end

function GroupSidebarActions.link(p: string, p2: string)
	return add(v2, p, p2) -- inferred equivalent call
end

function GroupSidebarActions.openGroup(p: string?, p2: string?, p3: string?, p4: string?, p5: string?)
	local v4 = latest(v, p) -- inferred equivalent call

	if not v4 then
		local v5

		if p then
			v5 = v2[p]
		end

		if v5 then
			local flag = true

			for i = #v5, 1, -1 do
				v4 = latest(v, v5[i]) -- inferred equivalent call

				if v4 then
					flag = false
					break
				end
			end

			if flag then
				v4 = nil
			end
		else
			v4 = nil
		end
	end

	if v4 then
		v4(p2, p3, p4, p5)
	end
end
function GroupSidebarActions.registerExplore(p: string, callback)
	return add(v3, p, callback) -- inferred equivalent call
end

function GroupSidebarActions.exploreClicked(p: string?)
	local v4 = latest(v3, p) -- inferred equivalent call

	if v4 then
		v4()
	end
end

return GroupSidebarActions
