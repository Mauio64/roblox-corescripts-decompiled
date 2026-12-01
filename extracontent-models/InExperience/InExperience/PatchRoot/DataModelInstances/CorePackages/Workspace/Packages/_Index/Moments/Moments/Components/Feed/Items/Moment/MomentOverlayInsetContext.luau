local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)

local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local context = React.createContext(0)
local ratioContext

if FFlagMomentsHideNavBarOnScroll then
	ratioContext = React.createContext(nil)
else
	ratioContext = nil
end

local MomentOverlayInsetContext = {}
MomentOverlayInsetContext.Context = context
MomentOverlayInsetContext.RatioContext = ratioContext

function MomentOverlayInsetContext.useMomentOverlayInset()
	return React.useContext(context)
end

function MomentOverlayInsetContext.useMomentOverlayInsetRatio()
	if ratioContext == nil then
		return nil
	end

	return React.useContext(ratioContext)
end

function MomentOverlayInsetContext.mapSlidingInsetPadding(object, p: number, p2: number)
	return object:map(function(p3: number)
		return UDim.new(0, p2 + math.round(p * p3))
	end)
end

return MomentOverlayInsetContext
