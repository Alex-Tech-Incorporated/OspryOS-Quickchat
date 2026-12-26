return function (OspryQC)
	return {
		--// Data
		Remote = nil,
		Client_Status = {},
		
		--// Sends a Command for the Client to process
		Send = function(Plr : Player, Command : string, ...)
			OspryQC.Remote.Remote:FireClient(Plr, Command, ...)
		end,
		
		--// Sends a Command for the Client to process to all Players
		SendAll = function(Command : string, ...)
			OspryQC.Remote.Remote:FireAllClients(Command, ...)
		end,
		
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
			local Remotes = OspryQC.functions.CreateObject("Folder", "Remotes", OspryQC.Shared)
			OspryQC.Remotes = Remotes
			OspryQC:debug(`Created Remotes Folder, running at {Remotes:GetFullName()}`)
			
			--// Create Remotes
			local Main = OspryQC.Remote.New("RemoteEvent", "QuickChat") :: RemoteEvent
			OspryQC.Remote.Remote = Main
			local Get = OspryQC.Remote.New("RemoteFunction", "Get") :: RemoteFunction
			
			
			
			-- Connections --
			
			--// Main Listener
			Main.OnServerEvent:Connect(function(Plr : Player, Command : string, ...)
				if Command == "Load_Client" then
					if OspryQC.Remote.Client_Status[Plr] then return end
					
					--// Start Loading Process
					OspryQC.Remote.Client_Status[Plr] = "Loading"
					OspryQC.Remote.Send(Plr, "Load_Client")
					OspryQC:debug(`Loading Client of {Plr.Name}`)
					
				else
					local func = OspryQC.Remote.Commands[Command]
					if not func then return end
					
					--// Execute
					func(Plr, ...)
				end
			end)
			
			--// Get Listener
			Get.OnServerInvoke = function(Plr : Player, Key : string, ...)
				--// locals
				const DataFunc = OspryQC.Remote.Returnables[Key]
				
				--// Check if DataFunc exists
				if not DataFunc then
					OspryQC:warn(`Failed to process Get request for @{Plr.Name}, there is no key called "{Key}.`)
					return {}
				end
				
				--// Fetch Data
				local Data = DataFunc(Plr, ...)
				return Data
			end
		end,
		
		--// Commands which can be used by the Client
		Commands = {
			Client_Loaded = function(Plr : Player)
				if OspryQC.Remote.Client_Status[Plr] ~= "Loading" then
					--// Log
					OspryQC:warn(
						`The Server has recieved an invalid command from {Plr.Name}!`
						..`\nThe Client has finished loading, but Loading was never started.`
					)
					
					--// Ignore
					return
				end
				
				--// Loading complete!
				OspryQC.Remote.Client_Status[Plr] = "Complete"
				OspryQC:debug(`The Client of {Plr.Name} has finished loading.`)
			end,
		},
		
		--// Values which can be called by the Client
		Returnables = {
			--// Config Data sent to the Client
			Config = function()
				return {
					Behavior = OspryQC.Config.Behavior,
				}
			end,
			
			--// Sends Phrases to the Client
			Prases = function()
				return OspryQC.Config.Phrases
			end,
			
			--// Sends the Version to the Client
			Version = function()
				return OspryQC.Version
			end,
		},
	}
end