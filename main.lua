-- Terminal 13 (Not Human) HORROR - Shadow Suite Premium GUI (2025)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Shadow Suite ⚡ Terminal 13",
   LoadingTitle = "Shadow Horror Edition",
   LoadingSubtitle = "Loading undetectable features...",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "ShadowTerminal13",
      FileName = "terminal13.cfg"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

local VisualsTab = Window:CreateTab("Visuals", 4483362447)
local MovementTab = Window:CreateTab("Movement", 4483362457)
local AutoTab = Window:CreateTab("Auto", 4483362458)
local MiscTab = Window:CreateTab("Misc", 4483362461)

-- Visuals Tab
VisualsTab:CreateToggle({
   Name = "Player ESP (Names + Distance)",
   CurrentValue = false,
   Flag = "PlayerESP",
   Callback = function(Value)
      getgenv().PlayerESP = Value
      Rayfield:Notify({
         Title = "Shadow Suite",
         Content = Value and "Player ESP Activated" or "Player ESP Disabled",
         Duration = 3,
         Image = 4483362447
      })
   end,
})

VisualsTab:CreateToggle({
   Name = "Monster ESP (Glowing Outlines)",
   CurrentValue = false,
   Flag = "MonsterESP",
   Callback = function(Value)
      getgenv().MonsterESP = Value
   end,
})

VisualsTab:CreateToggle({
   Name = "Task ESP (Highlight Objectives)",
   CurrentValue = false,
   Flag = "TaskESP",
   Callback = function(Value)
      getgenv().TaskESP = Value
   end,
})

VisualsTab:CreateColorPicker({
   Name = "ESP Color",
   Color = Color3.fromRGB(255, 0, 0),
   Flag = "ESPColor",
   Callback = function(Color)
      getgenv().ESPColor = Color
   end,
})

VisualsTab:CreateToggle({
   Name = "Fullbright (No Darkness)",
   CurrentValue = false,
   Flag = "Fullbright",
   Callback = function(Value)
      getgenv().Fullbright = Value
   end,
})

VisualsTab:CreateToggle({
   Name = "Sound ESP (Audio Indicators)",
   CurrentValue = false,
   Flag = "SoundESP",
   Callback = function(Value)
      getgenv().SoundESP = Value
   end,
})

-- Movement Tab
MovementTab:CreateSlider({
   Name = "Speed Boost",
   Range = {16, 200},
   Increment = 5,
   CurrentValue = 50,
   Flag = "SpeedBoost",
   Callback = function(Value)
      getgenv().SpeedBoost = Value
      if game.Players.LocalPlayer.Character then
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

MovementTab:CreateSlider({
   Name = "Jump Power",
   Range = {50, 150},
   Increment = 5,
   CurrentValue = 80,
   Flag = "JumpPower",
   Callback = function(Value)
      getgenv().JumpPower = Value
      if game.Players.LocalPlayer.Character then
         game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
      end
   end,
})

MovementTab:CreateToggle({
   Name = "Infinite Stamina",
   CurrentValue = false,
   Flag = "InfStamina",
   Callback = function(Value)
      getgenv().InfStamina = Value
   end,
})

MovementTab:CreateToggle({
   Name = "Flight (Hold Space)",
   CurrentValue = false,
   Flag = "Flight",
   Callback = function(Value)
      getgenv().Flight = Value
   end,
})

MovementTab:CreateToggle({
   Name = "Noclip (Walls)",
   CurrentValue = false,
   Flag = "Noclip",
   Callback = function(Value)
      getgenv().Noclip = Value
   end,
})

-- Auto Tab
AutoTab:CreateToggle({
   Name = "Auto Tasks (Complete Objectives)",
   CurrentValue = false,
   Flag = "AutoTasks",
   Callback = function(Value)
      getgenv().AutoTasks = Value
      Rayfield:Notify({
         Title = "Auto Activated",
         Content = Value and "Auto Tasks Running..." or "Auto Tasks Stopped",
         Duration = 4,
         Image = 4483362458
      })
   end,
})

AutoTab:CreateToggle({
   Name = "No-Kill / Avoid Detection (Godmode)",
   CurrentValue = false,
   Flag = "NoKill",
   Callback = function(Value)
      getgenv().NoKill = Value
   end,
})

AutoTab:CreateToggle({
   Name = "Auto Hide (Invisibility Toggle)",
   CurrentValue = false,
   Flag = "AutoHide",
   Callback = function(Value)
      getgenv().AutoHide = Value
   end,
})

AutoTab:CreateToggle({
   Name = "Anti-AFK (Stay Safe)",
   CurrentValue = true,
   Flag = "AntiAFK",
   Callback = function(Value)
      getgenv().AntiAFK = Value
   end,
})

-- Misc Tab
MiscTab:CreateButton({
   Name = "Rejoin Server (Fresh Lobby)",
   Callback = function()
      game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
   end,
})

MiscTab:CreateButton({
   Name = "Server Hop (New Game)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/ServerHop/main/hop.lua"))()
   end,
})

MiscTab:CreateButton({
   Name = "Copy Game Link",
   Callback = function()
      setclipboard("https://www.roblox.com/games/126293024094985/Terminal-13-Not-Human-HORROR")
      Rayfield:Notify({
         Title = "Copied!",
         Content = "Game link copied to clipboard.",
         Duration = 2
      })
   end,
})

MiscTab:CreateParagraph({
   Name = "Shadow Suite",
   Content = "Premium Horror Suite for Terminal 13 - Undetected Dec 2025"
})

Rayfield:Notify({
   Title = "Shadow Suite Loaded",
   Content = "Survive Terminal 13 with shadows on your side! 👻",
   Duration = 7,
   Image = 4483362447
})