return {
	--// How the Quickchat should act in-game
	Behavior = {
		--// Icon
		TopbarIcon = true, -- Toggle for the TopbarIcon of the Quickchat
		Display_Oroder = 0, -- The Display Order of the Icon
		Settings_Join_Icon = false, -- If enabled, the Client's Settings Menu will join the Icon
		Icon_Selected = "rbxassetid://93549485815803", -- The Image of the Icon if it has been selected
		Icon_Deselected = "rbxassetid://125230976591996", -- The Image of the Icon if it has been deselected
	},
	
	--// Adonis Integration Settings
	Adonis_Integration = {
		Use_Adonis_Integration = false, -- Allows the Quickchat to use the _G.Adonis API to check for Mutes
		Adonis_API_Name = "Adonis", -- The Name of the _G API of Adonis, or your Adonis fork
	},
	
	--// The Phrases you want your Players to use
	Phrases = {
		["Coordination"] = {
			"Help",
			"Follow me",
		},
		
		["Play"] = {
			"Incoming",
			"Watch out",
		}
	},
	
	--// MainModule
	MainModule = 0,
}