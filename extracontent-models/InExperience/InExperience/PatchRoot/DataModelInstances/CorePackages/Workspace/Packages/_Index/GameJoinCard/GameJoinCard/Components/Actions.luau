local Types = require(script.Types)
local TextKeys = require(script.TextKeys)
local ContextCopyTextKeys = require(script.ContextCopyTextKeys)
local resolveJoinCardActions = require(script.resolveJoinCardActions)
local buildJoinCardActionsComponent = require(script.buildJoinCardActionsComponent)
return {
	factories = require(script.actionFactories),
	resolveJoinCardActions = resolveJoinCardActions,
	buildJoinCardActionsComponent = buildJoinCardActionsComponent,
	TextKeys = TextKeys,
	ContextCopyTextKeys = ContextCopyTextKeys,
	Types = Types
}
