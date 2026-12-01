local ScrollablePartialPageModal = {
	ScrollablePartialPageModal = require(script.ScrollablePartialPageModalContainer),
	getMaxMiddleHeight = 0
}
local getMaxMiddleHeight = require(script.getMaxMiddleHeight)
ScrollablePartialPageModal.getMaxMiddleHeight = getMaxMiddleHeight.getMaxMiddleHeight
return ScrollablePartialPageModal
