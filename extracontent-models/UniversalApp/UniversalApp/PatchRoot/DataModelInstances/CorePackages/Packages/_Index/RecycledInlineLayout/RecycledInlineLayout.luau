require(script.Types)
local InlineLayout = require(script.Components.InlineLayout)
local Image = require(script.Leaves.Image)
local Link = require(script.Spans.Link)
require(script.Utils.RichText)
local SelectableText = require(script.Leaves.SelectableText)
require(script.Utils.SplitText)
local Text = require(script.Leaves.Text)
local Toolkit = require(script.Toolkit)
local ViewRecyclerReact = require(script.Parent.ViewRecyclerReact)
require(script.Definitions.defineDecoration)
require(script.Definitions.defineLeaf)
require(script.Definitions.defineSpan)

local RecycledInlineLayout = {
	isSupported = ViewRecyclerReact.useRectPlacement ~= nil,
	InlineLayout = InlineLayout,
	RecyclingScope = 0,
	Text = 0,
	SelectableText = 0,
	Image = 0,
	Link = 0,
	HardBreak = 0,
	isElement = 0,
	measureNaturalWidth = 0,
	definitions = 0,
	defineLeaf = 0,
	defineSpan = 0,
	defineDecoration = 0,
	useReportedSize = 0,
	useReportedFrameSize = 0,
	TextLeaf = 0,
	RichText = 0,
	SplitText = 0,
	Utils = 0
}

local RecyclingScope = require(script.Components.RecyclingScope)
RecycledInlineLayout.RecyclingScope = RecyclingScope.RecyclingScope
RecycledInlineLayout.Text = Text.Text
RecycledInlineLayout.SelectableText = SelectableText.SelectableText
RecycledInlineLayout.Image = Image.Image
RecycledInlineLayout.Link = Link.Link
RecycledInlineLayout.HardBreak = require(script.Definitions.HardBreak)
RecycledInlineLayout.isElement = require(script.Definitions.isElement)
RecycledInlineLayout.measureNaturalWidth = require(script.Layout.measureNaturalWidth)

RecycledInlineLayout.definitions = {
	Text = Text.definition,
	SelectableText = SelectableText.definition,
	Image = Image.definition,
	Link = Link.definition,
	LinkDecoration = Link.LinkDecoration
}

RecycledInlineLayout.defineLeaf = Toolkit.defineLeaf
RecycledInlineLayout.defineSpan = Toolkit.defineSpan
RecycledInlineLayout.defineDecoration = Toolkit.defineDecoration
RecycledInlineLayout.useReportedSize = Toolkit.useReportedSize
RecycledInlineLayout.useReportedFrameSize = Toolkit.useReportedFrameSize
RecycledInlineLayout.TextLeaf = Toolkit.TextLeaf
RecycledInlineLayout.RichText = Toolkit.RichText
RecycledInlineLayout.SplitText = Toolkit.SplitText
RecycledInlineLayout.Utils = Toolkit.Utils
return RecycledInlineLayout
