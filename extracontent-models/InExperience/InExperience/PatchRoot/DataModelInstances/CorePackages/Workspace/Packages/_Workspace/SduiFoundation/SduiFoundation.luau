local parent = script.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagMigrateSduiButton = SharedFlags.FFlagMigrateSduiButton
local SharedFlags2 = require(parent.SharedFlags)
local FFlagMigrateSduiSkeleton = SharedFlags2.FFlagMigrateSduiSkeleton

local SduiFoundation = {
	["registerFoundationComponents"] = nil,
	["registerFoundationComponents"] = nil,
	["registerFoundationComponents"] = nil,
	["registerFoundationComponents"] = nil,
	registerFoundationComponents = require(script.System.registerFoundationComponents)
}
local sduiButton

if not FFlagMigrateSduiButton then
	sduiButton = require(script.Components.SduiButton)
end

SduiFoundation.SduiButton = sduiButton

SduiFoundation.SduiIcon = require(script.Components.SduiIcon)
local sduiSkeleton

if not FFlagMigrateSduiSkeleton then
	sduiSkeleton = require(script.Components.SduiSkeleton)
end

SduiFoundation.SduiSkeleton = sduiSkeleton
SduiFoundation["jest.config"] = script["jest.config"]
return SduiFoundation
