return function (OspryQC)
	return {
		--// Creates a new RemoteEvent or Function
		New = function(ClassName : string, Name : string): RemoteEvent | RemoteFunction
			local NewRemote = Instance.new(ClassName)
			NewRemote.Name = Name
			NewRemote.Parent = OspryQC.Remotes
			
			--// Return
			return NewRemote
		end,
		
		--// Initializes the Remote Module
		Init = function()
			--// Create Remotes Folder
			local RemotesShared = Instance.new("Folder")
			RemotesShared.Name = "Remotes"
			RemotesShared.Parent = OspryQC.Shared
			OspryQC.Remotes = RemotesShared
			OspryQC:debug(`Created Remotes Folder, running at {RemotesShared:GetFullName()}`)
			
			--// Create Remotes
			local Main = OspryQC.Remote.New("RemoteEvent", "QuickChat") :: RemoteEvent
			local GetPhrases = OspryQC.Remote.New("RemoteFunction", "Get_Phrases") :: RemoteFunction
		end,
	}
end