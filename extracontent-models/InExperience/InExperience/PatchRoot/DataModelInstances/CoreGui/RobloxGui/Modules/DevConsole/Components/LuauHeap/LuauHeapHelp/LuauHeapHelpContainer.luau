local CorePackages = game:GetService("CorePackages")
local Packages = CorePackages.Packages
local React = require(Packages.React)

local LuauHeapHelpView = require(script.Parent.LuauHeapHelpView)
local useLuauHeapHelpViewModel = require(script.Parent.useLuauHeapHelpViewModel)

local function LuauHeapHelpContainer(p)
	local v = useLuauHeapHelpViewModel(p)
	return React.createElement(LuauHeapHelpView, v)
end

return LuauHeapHelpContainer
