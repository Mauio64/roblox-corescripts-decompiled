local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local MomentsGetMomentsUserStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsGetMomentsUserStore")

local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/getLocalUserId")
local useMomentsTabIsVisible = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useMomentsTabIsVisible")
local dispatchPostOutcome = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostOutcome/dispatchPostOutcome")
local findPostOutcomeRecord = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostOutcome/findPostOutcomeRecord")
local sendrPostOutcomeToast = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostOutcome/sendrPostOutcomeToast")

local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Loggers").Logger:new("Moments.Upload")

local fFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast

local function useHandlePostOutcomeToast()
	local v6 = useMomentsTabIsVisible()
	React.useEffect(function()
		if v6 then
			return sendrPostOutcomeToast.listen(function(p2)
				local parsed = sendrPostOutcomeToast.parse(p2)

				if parsed == nil then
					v5:debug(
						"event=post_outcome_toast decision=shown reason=no_outcome hasLifecycleData={}",
						(tostring(p2.lifecycleData ~= nil))
					)

					return
				end

				local v7 = getLocalUserId()

				local v8 = if v7 ~= nil then MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[v7] else nil

				local v9, v10 = findPostOutcomeRecord(v8 or {}, parsed.correlationId)

				if v7 == nil or v9 == nil then
					v5:debug(
						"event=post_outcome_toast status={} decision=shown reason=unmatched correlationId={}",
						parsed.status,
						parsed.correlationId
					)
				else
					dispatchPostOutcome({
						outcome = parsed,
						record = v9,
						userId = v7,
						matchedByCorrelationId = v10,
						hideToast = function()
							if fFlagMomentsHidePostOutcomeToast then
								return sendrPostOutcomeToast.dismiss(p2)
							end

							return false
						end
					})
				end
			end)
		end

		return nil
	end, { v6 })
end

return useHandlePostOutcomeToast
