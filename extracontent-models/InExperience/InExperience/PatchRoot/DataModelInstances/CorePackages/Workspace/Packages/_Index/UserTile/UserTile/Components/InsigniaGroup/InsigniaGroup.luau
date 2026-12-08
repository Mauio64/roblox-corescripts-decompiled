local UserTile = script:FindFirstAncestor("UserTile")
local parent = UserTile.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

local InsigniaType = require(UserTile.Enums.InsigniaType)

local View = Foundation.View
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName

local v = {
	InsigniaType.Trusted,
	InsigniaType.Verified,
	InsigniaType.RobloxPlus,
	InsigniaType.RobloxAdmin
}

local v2 = {
	[InsigniaType.Trusted] = IconName.CircleStar,
	[InsigniaType.Verified] = IconName.VerifiedMono,
	[InsigniaType.RobloxPlus] = IconName.RobloxPlus,
	[InsigniaType.RobloxAdmin] = IconName.Tilt
}

local v3 = {
	[InsigniaType.Trusted] = "trusted",
	[InsigniaType.Verified] = "verified",
	[InsigniaType.RobloxPlus] = "roblox-plus",
	[InsigniaType.RobloxAdmin] = "roblox-admin"
}

local function InsigniaGroup(props)
	local v4 = useTokens()

	local testId = props.testId or "--insignia-group"
	local set = {}

	for _, item in props.items do
		set[item] = true
	end

	local children = {}

	for k, v5 in v do
		if not set[v5] then
			continue
		end

		local formatted = `{testId}--{v3[v5]}`
		children[v5] = React.createElement(Icon, {
			name = v2[v5],
			size = props.size,
			style = v4.Color.Content.Emphasis,
			LayoutOrder = k,
			testId = formatted
		})
	end

	if next(children) == nil then
		return nil
	end

	return React.createElement(View, {
		tag = "row align-y-center auto-xy",
		LayoutOrder = props.layoutOrder,
		onActivated = props.onActivated,
		selection = props.onActivated and { Selectable = true } or nil,
		testId = testId
	}, children)
end

return InsigniaGroup
