local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserTile/Foundation")
local useTokens = Foundation.Hooks.useTokens

local InsigniaType = require("@game/CorePackages/Workspace/Packages/_Index/UserTile/UserTile/Enums/InsigniaType")

local view = Foundation.View
local icon = Foundation.Icon
local iconName = Foundation.Enums.IconName

local v5 = {
	InsigniaType.Trusted,
	InsigniaType.Verified,
	InsigniaType.RobloxPlus,
	InsigniaType.RobloxAdmin
}

local v6 = {
	[InsigniaType.Trusted] = iconName.CircleStar,
	[InsigniaType.Verified] = iconName.VerifiedMono,
	[InsigniaType.RobloxPlus] = iconName.RobloxPlus,
	[InsigniaType.RobloxAdmin] = iconName.Tilt
}

local v7 = {
	[InsigniaType.Trusted] = "trusted",
	[InsigniaType.Verified] = "verified",
	[InsigniaType.RobloxPlus] = "roblox-plus",
	[InsigniaType.RobloxAdmin] = "roblox-admin"
}

local function InsigniaGroup(props)
	local v8 = useTokens()

	local testId = props.testId or "--insignia-group"
	local set = {}

	for k, item in props.items do
		set[item] = true
	end

	local children = {}

	for k, v9 in v5 do
		if not set[v9] then
			continue
		end

		local formatted = `{testId}--{v7[v9]}`
		children[v9] = React.createElement(icon, {
			name = v6[v9],
			size = props.size,
			style = v8.Color.Content.Emphasis,
			LayoutOrder = k,
			testId = formatted
		})
	end

	if next(children) == nil then
		return nil
	end

	return React.createElement(view, {
		tag = "row align-y-center auto-xy",
		LayoutOrder = props.layoutOrder,
		onActivated = props.onActivated,
		selection = props.onActivated and { Selectable = true } or nil,
		testId = testId
	}, children)
end

return InsigniaGroup
