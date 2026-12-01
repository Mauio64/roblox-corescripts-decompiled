local module = require("@luauforge/bundled/dAc")

require("@luauforge/bundled/dAd")

return {
	Modules = {
		LuaApp = {
			Actions = {
				Games = {
					AddContentMetadata = require("@luauforge/bundled/dAO"),
					AddOmniRecommendations = require("@luauforge/bundled/dAP"),
					AppendGameSortsInGroup = require("@luauforge/bundled/dAQ"),
					SetGameSortsInGroup = require("@luauforge/bundled/dAR"),
					SetOmniAutocompleteSorts = require("@luauforge/bundled/dAS"),
					SetOmniRecommendationsMetadataRequestStatus = require("@luauforge/bundled/dAT"),
					SetOmniRecommendationsRefreshTime = require("@luauforge/bundled/dAU"),
					UpdateGameMedia = require("@luauforge/bundled/dAV")
				},
				AppendSearchInGames = require("@luauforge/bundled/dAy"),
				SetHomePageUpsellCardVariation = require("@luauforge/bundled/dAW"),
				SetSearchInGames = require("@luauforge/bundled/dAx"),
				SetSearchInGamesStatus = require("@luauforge/bundled/dAu"),
				AddTextSearchResults = require("@luauforge/bundled/dAM"),
				RemoveTextSearchResults = require("@luauforge/bundled/dAX")
			},
			Analytics = {
				Events = {
					Games = { GameDetailsEvents = require("@luauforge/bundled/dAY") }
				},
				Sessions = { OmniSearchSessionUtil = require("@luauforge/bundled/dBa") }
			},
			Common = {
				Experience = { getPlayButtonProps = require("@luauforge/bundled/dBc") }
			},
			Components = {
				EventReceivers = { OnGameLeaveReceiver = require("@luauforge/bundled/dBf") },
				ExperienceDetails = { ExperienceRatings = require("@luauforge/bundled/dBN") },
				Games = {
					AppFeaturedGameTileTwoByTwo = require("@luauforge/bundled/dBY"),
					GameGridSelector = require("@luauforge/bundled/dCn"),
					GameGridTable = require("@luauforge/bundled/dCv"),
					OmniFeedAutoRefresher = require("@luauforge/bundled/dCB")
				},
				Generic = { GridView = require("@luauforge/bundled/dCt") },
				Search = {
					SearchTypeSelection = {
						Context = require("@luauforge/bundled/dDe"),
						SearchSelectionTypeHeader = require("@luauforge/bundled/dDf")
					}
				}
			},
			DesignTokenMappers = { experienceDetailsTokenMapper = require("@luauforge/bundled/dDg") },
			Enum = {
				SearchRetrievalStatus = require("@game/CorePackages/Packages/_Index/RoduxNetworking/RoduxNetworking/NetworkStatus/EnumNetworkStatus"),
				PaginationMethod = require("@luauforge/bundled/dAF")
			},
			Flags = {
				FFlagSearchEmphasisViewportNonSdui = require("@luauforge/bundled/dAN"),
				GetFFlagEnableHomePageUpsellCard = require("@luauforge/bundled/dDh"),
				GetFFlagFixFetchNextOmniWithoutPageToken = require("@luauforge/bundled/dBJ"),
				GetFFlagLuaAppUpdateGameSortGridRowHeight10ft = require("@luauforge/bundled/dCu"),
				GetFFlagShowCreatorNameOnEmphasisSearchTileIXP = require("@luauforge/bundled/dAB")
			},
			Http = {
				Requests = {
					DiscoveryApi = {
						OmniGetRecommendationsMetadata = require("@luauforge/bundled/dDi")
					},
					GamesApi = { GetSearchLandingPageSuggestion = require("@luauforge/bundled/dDj") },
					SearchGetOmniSearch = require("@luauforge/bundled/dDk")
				}
			},
			Models = {
				DiscoveryApi = {
					OmniRecommendations = require("@luauforge/bundled/dBI"),
					getFormattedTextSearchEntry = require("@luauforge/bundled/dAI")
				},
				GamesApi = {
					GameMediaEntry = require("@luauforge/bundled/dDl"),
					GameSearchEntry = require("@luauforge/bundled/dAz")
				},
				GameSortGroup = require("@luauforge/bundled/dDm"),
				SearchInGames = require("@luauforge/bundled/dAC")
			},
			Reducers = {
				Games = {
					GameMedia = require("@luauforge/bundled/dDn"),
					GameSortGroups = require("@luauforge/bundled/dDo"),
					OmniRecommendations = require("@luauforge/bundled/dDp"),
					OmniRecommendationsRefreshTime = require("@luauforge/bundled/dDq")
				},
				FetchHomePageDataStatusAll = require("@luauforge/bundled/dDr"),
				GamesPageDataStatus = require("@luauforge/bundled/dDt"),
				HomePageDataStatus = require("@luauforge/bundled/dDv"),
				HomePageUpsellCardVariation = require("@luauforge/bundled/dDx"),
				OmniRecommendationsMetadataRetrievalStatus = require("@luauforge/bundled/dDy"),
				RequestsStatus = require("@luauforge/bundled/dDz")
			},
			Thunks = {
				Games = {
					ApiFetchGameMedia = require("@luauforge/bundled/dDB"),
					ApiFetchGamesData = require("@luauforge/bundled/dDD"),
					ApiFetchGamesInSort = require("@luauforge/bundled/dDE"),
					RefreshExpiringSortTokens = require("@luauforge/bundled/dDG"),
					updateGamesSortData = require("@luauforge/bundled/dCG")
				},
				Omni = {
					ApiFetchOmniRecommendations = require("@luauforge/bundled/dBp"),
					ApiFetchOmniRecommendationsMetadata = require("@luauforge/bundled/dDH"),
					parseAndAddContentMetadata = require("@luauforge/bundled/dBz")
				},
				Search = {
					ApiFetchGameSearchResults = require("@luauforge/bundled/dDI"),
					ApiFetchSearchLandingPage = require("@luauforge/bundled/dDM"),
					HandleGameSearchResults = require("@luauforge/bundled/dAd")
				},
				FetchAdditionalFriendsInfo = require("@luauforge/bundled/dDN"),
				FetchDataWithErrorToasts = require("@luauforge/bundled/dDO"),
				FetchGamesPageData = require("@luauforge/bundled/dDQ"),
				FetchHomePageData = require("@luauforge/bundled/dDS"),
				FetchHomePageContactMethodModuleVariation = require("@luauforge/bundled/dDU"),
				PostHomePageContactMethodModuleVariationDismiss = require("@luauforge/bundled/dEW"),
				FetchUserDataForHomePage = require("@luauforge/bundled/dDW"),
				LegacyUpdateUsers = require("@game/CoreGui/RobloxGui/Modules/Settings/Pages/ShareGame/Thunks/ApiFetchUsersFriends"),
				RefreshGameSorts = require("@luauforge/bundled/dEY")
			},
			Util = {
				Omni = { OmniUtils = require("@luauforge/bundled/dBy") }
			}
		},
		Personalization = {
			Analytics = {
				queryImpressionsEvent = require("@luauforge/bundled/dEZ"),
				querySuggestionClicked = require("@luauforge/bundled/dFa")
			},
			Games = {
				DataStore = { GenerateTopicContents = require("@luauforge/bundled/dBw") },
				Discovery = { DiscoveryNextPageId = require("@luauforge/bundled/dFb") },
				GameCollectionCarousel = require("@luauforge/bundled/dFc"),
				useLoadGamesForSortFromGamesApi = require("@luauforge/bundled/dFj"),
				useLoadMoreGames = require("@luauforge/bundled/dFk")
			},
			OmniFeed = {
				DataStore = {
					AddExploreOmniItems = require("@luauforge/bundled/dDd"),
					AddSearchResultsOmniFeed = require("@luauforge/bundled/dAH"),
					ClearFeedItemRenderedRows = require("@luauforge/bundled/dFl"),
					ClearGameGridFlexFeedItemBounds = require("@luauforge/bundled/dFm"),
					FeedItemModel = require("@luauforge/bundled/dFn"),
					GameGridFlexFeedItemBounds = require("@luauforge/bundled/dFo"),
					OmniItemsGlobalLayoutData = require("@luauforge/bundled/dFq"),
					SetGameGridFlexFeedItemInput = require("@luauforge/bundled/dFp"),
					SetFeedItemRenderedRows = require("@luauforge/bundled/dFr"),
					useUpdateFeedItemRenderedRows = require("@luauforge/bundled/dFs")
				},
				FeedItems = {
					GameCarouselFeedItem = require("@luauforge/bundled/dFt"),
					GameFiltersFeedItem = require("@luauforge/bundled/dFw"),
					HomeGameGridFlexFeedItem = require("@luauforge/bundled/dFy"),
					SearchGameGridFeedItem = require("@luauforge/bundled/dFD"),
					SearchTextFeedItem = require("@luauforge/bundled/dFI"),
					SongCarouselFeedItem = require("@luauforge/bundled/dFL")
				},
				OmniFeedImpressionsDetector = require("@luauforge/bundled/dGc"),
				OmniFeedProps = require("@luauforge/bundled/dFu"),
				resolveSearchViewportSize = require("@luauforge/bundled/dDL"),
				useGridFlexFeedItemBounds = require("@luauforge/bundled/dFC")
			},
			Search = {
				FIntSearchLandingPageSideMargin = require("@luauforge/bundled/dFv"),
				mapContentTypeToTreatmentType = require("@luauforge/bundled/dAG"),
				SearchConstants = require("@luauforge/bundled/dGd"),
				SearchPill = require("@luauforge/bundled/dGe"),
				SearchTextBanner = require("@luauforge/bundled/dFJ")
			},
			Sessions = {
				DataStore = {
					PageSessionTimestamp = module.PageSessionTimestamp,
					SetPageSessionTimestamp = module.SetPageSessionTimestamp
				},
				DiscoverPageSession = require("@luauforge/bundled/dCF"),
				SearchLandingPageSession = require("@luauforge/bundled/dGf")
			}
		}
	}
}
