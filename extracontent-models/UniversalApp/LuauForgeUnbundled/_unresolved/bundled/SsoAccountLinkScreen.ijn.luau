local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
require("@luauforge/bundled/gyR")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local module2 = require("@luauforge/bundled/gzT")
local RobloxAppToastsRodux = require("@game/CorePackages/Workspace/Packages/_Index/RobloxAppToastsRodux/RobloxAppToastsRodux")

local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dPr").NavigationCommands else nil

local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local function toPageProps(param, isFocused)
	local linkCandidateTokenId = param.linkCandidateTokenId
	local host = param.host

	if linkCandidateTokenId == nil or host == nil then
		return nil
	end

	local v5

	if param.provider == "google" then
		v5 = "google"
		return {
			linkCandidateTokenId = linkCandidateTokenId,
			provider = v5,
			host = host,
			isPageFocused = isFocused
		}
	end

	if param.provider ~= "apple" then
		return nil
	end

	v5 = "apple"
	return {
		linkCandidateTokenId = linkCandidateTokenId,
		provider = v5,
		host = host,
		isPageFocused = isFocused
	}
end

local function SsoAccountLinkScreen(p2)
	local v5 = useDispatch()
	local navigation = p2.navigation
	local v6 = toPageProps(navigation.getParam("extraProps", {}), navigation.isFocused)
	local v7 = v6 == nil
	React.useEffect(function()
		if not v7 then
			return
		end

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.back()
		else
			v5(RobloxAppToastsRodux())
		end
	end, { v7, v5 })

	if v6 == nil then
		return nil
	end

	return React.createElement(module2.LinkAccountPage, v6)
end

return SsoAccountLinkScreen
