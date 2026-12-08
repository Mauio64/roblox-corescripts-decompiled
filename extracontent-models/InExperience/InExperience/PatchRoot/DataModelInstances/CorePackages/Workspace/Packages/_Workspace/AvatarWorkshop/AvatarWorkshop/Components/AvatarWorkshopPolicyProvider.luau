local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local AvatarPolicies = require(parent.AvatarPolicies)
local avatarPolicies = AvatarPolicies.AvatarPolicies
local React = require(parent.React)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy

local policy = { AppFeaturePolicies, avatarPolicies }

local function AvatarWorkshopPolicyProvider(p)
	return React.createElement(RoactAppPolicy.Provider, { policy = policy }, p.children)
end

return AvatarWorkshopPolicyProvider
