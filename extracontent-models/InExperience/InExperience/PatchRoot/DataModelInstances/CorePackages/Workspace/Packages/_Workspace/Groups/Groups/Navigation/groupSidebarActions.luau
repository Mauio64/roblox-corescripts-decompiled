local v = {}

local v2 = {}

local function add(p, p2: string, p3) -- 2 equivalent calls inferred from this helper
	local v3 = p[p2]

	if not v3 then
		v3 = {}
		p[p2] = v3
	end

	table.insert(v3, p3)
	return function()
		local index = table.find(v3, p3)

		if index then
			table.remove(v3, index)
		end

		if #v3 == 0 and p[p2] == v3 then
			p[p2] = nil
		end
	end
end

local function latest(p, p2: string?) -- 3 equivalent calls inferred from this helper
	local v3

	if p2 then
		v3 = p[p2]
	end

	if v3 then
		return v3[#v3]
	end

	return nil
end

local function linkedHandler(p: string?)
	local v3

	if p then
		v3 = v2[p]
	end

	if not v3 then
		return nil
	end

	for i = #v3, 1, -1 do
		local selected = latest(v, v3[i]) -- inferred equivalent call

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
	local v3 = latest(v, p) -- inferred equivalent call

	if not v3 then
		local v4

		if p then
			v4 = v2[p]
		end

		if v4 then
			local flag = true

			for i = #v4, 1, -1 do
				v3 = latest(v, v4[i]) -- inferred equivalent call

				if v3 then
					flag = false
					break
				end
			end

			if flag then
				v3 = nil
			end
		else
			v3 = nil
		end
	end

	if v3 then
		v3(p2, p3, p4, p5)
	end
end

return GroupSidebarActions
