local module = require("@luauforge/bundled/iNm")
require("@luauforge/bundled/iMr")
require("@luauforge/bundled/iNg")

local function readSidebarItem(p2, p3)
	local groupId = p2.propSignals and p2.propSignals.groupId
	local v5 = if groupId then groupId(p3).data else p2.props and p2.props.groupId

	if typeof(v5) ~= "string" then
		return nil, nil
	end

	local data = module.Group.getGroupInfoStore().getGroupInfo(v5).data(p3)
	local name = if data then data.name else nil

	if typeof(name) == "string" then
		return v5, name
	end

	return v5, nil
end

return readSidebarItem
