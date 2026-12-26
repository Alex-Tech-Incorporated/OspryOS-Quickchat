--// Client Framework
return function (Client)
	return {
		--// Remotes
		GetEvent = Client.Remotes:WaitForChild("Get"),
		QuickChat = Client.Remotes:WaitForChild("QuickChat"),
		
		--// Sends a Get Request to the Server
		Get = function(Key : string, ...): any
			--// Data
			local Data = Client.Remote.GetEvent:InvokeServer(Key, ...)
			return Data
		end,
		
		--// Sends an Action to the Server
		Send = function(Command : string, ...)
			Client.Remote.QuickChat:FireServer(Command, ...)
		end,
		
		--// Initializes Remote
		Init = function()
			Client:print(`Conencting ClientEvent...`)
			
			--// Connect Listener
			Client.Remote.QuickChat.OnClientEvent:Connect(function(Command : string, ...)
				Client.Remote.Commands[Command](...)
			end)
		end,
		
		
		
		--// functions the Server can use
		Commands = {
			--// Loads the Client
			Load_Client = function()
				const Start = os.clock()
				Client:print(`Loading Client...`)
				
				--// Configure
				local ServerConfig = Client.Remote.Get("Config")
				for Key, Value in ServerConfig do
					Client.Config[Key] = Value
				end
				Client:debug(`Configured.`, Client.Config)
				
				--// Load Modules
				Client:debug(`Loading Modules...`)
				for _, Module in Client.Loading_Order do
					Module.Init()
				end
				Client:debug(`Modules loaded.`)
				
				--// Get Version
				Client.Version = Client.Remote.Get("Version")
				
				--// Complete
				Client:print(`Client v{Client.Version} successfully initialized.`)
				Client:debug(`Took {os.clock() - Start} second(s)`)
				Client.Remote.Send("Client_Loaded")
			end,
		},
	}
end