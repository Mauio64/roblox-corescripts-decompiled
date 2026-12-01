local Behaviors = require(script.Behaviors)
local Corner = require(script.Corner)
local Edge = require(script.Edge)
local PlacementKind = require(script.PlacementKind)
require(script.Types)
return {
	Behaviors = Behaviors,
	Corner = Corner,
	Edge = Edge,
	PlacementKind = PlacementKind,
	Window = require(script.Window),
	["jest.config"] = script["jest.config"]
}
