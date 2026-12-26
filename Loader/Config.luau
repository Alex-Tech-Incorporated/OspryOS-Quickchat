return {
	--// How the Quickchat should act in-game
	Behavior = {
		--// Icon
		TopbarIcon = true, -- Toggle for the TopbarIcon of the Quickchat
		
		--// Adonis Integration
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