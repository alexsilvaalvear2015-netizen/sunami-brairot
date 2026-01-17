-- SUPER VELOCIDAD PRO
-- By Alex

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

local velocidadNormal = 16
local velocidadActual = 30
local activado = false
local menuAbierto = true

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

-- Botón abrir/cerrar
local toggle = Instance.new("TextButton")
toggle.Parent = gui
toggle.Size = UDim2.new(0,50,0,50)
toggle.Position = UDim2.new(0,20,0.5,-25)
toggle.Text = "+"
toggle.BackgroundColor3 = Color3.fromRGB(120,120,120)
toggle.TextColor3 = Color3.fromRGB(255,255,255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 25
toggle.Active = true
toggle.Draggable = true

-- Frame principal
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,260,0,170)
frame.Position = UDim2.new(0,80,0.5,-85)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Active = true
frame.Draggable = true

local titulo = Instance.new("TextLabel")
titulo.Parent = frame
titulo.Size = UDim2.new(1,0,0,35)
titulo.Text = "SUPER VELOCIDAD"
titulo.BackgroundColor3 = Color3.fromRGB(55,55,55)
titulo.TextColor3 = Color3.fromRGB(255,255,255)
titulo.Font = Enum.Font.GothamBold
titulo.TextSize = 16

-- Botón activar (arcoíris)
local activar = Instance.new("TextButton")
activar.Parent = frame
activar.Size = UDim2.new(0.9,0,0,40)
activar.Position = UDim2.new(0.05,0,0.3,0)
activar.Text = "ACTIVAR SUPER VELOCIDAD"
activar.TextColor3 = Color3.fromRGB(255,255,255)
activar.Font = Enum.Font.GothamBold
activar.TextSize = 14

-- Botones + y -
local mas = Instance.new("TextButton")
mas.Parent = frame
mas.Size = UDim2.new(0.4,0,0,35)
mas.Position = UDim2.new(0.05,0,0.65,0)
mas.Text = "+"
mas.Font = Enum.Font.GothamBold
mas.TextSize = 20
mas.TextColor3 = Color3.fromRGB(255,255,255)
mas.BackgroundColor3 = Color3.fromRGB(0,120,255)

local menos = Instance.new("TextButton")
menos.Parent = frame
menos.Size = UDim2.new(0.4,0,0,35)
menos.Position = UDim2.new(0.55,0,0.65,0)
menos.Text = "-"
menos.Font = Enum.Font.GothamBold
menos.TextSize = 20
menos.TextColor3 = Color3.fromRGB(255,255,255)
menos.BackgroundColor3 = Color3.fromRGB(255,80,80)

-- Arcoíris pastel animado
task.spawn(function()
	local h = 0
	while true do
		h = (h + 0.002) % 1
		activar.BackgroundColor3 = Color3.fromHSV(h, 0.4, 1)
		task.wait(0.03)
	end
end)

-- Funciones
activar.MouseButton1Click:Connect(function()
	activado = not activado
	if activado then
		hum.WalkSpeed = velocidadActual
		activar.Text = "DESACTIVAR SUPER VELOCIDAD"
	else
		hum.WalkSpeed = velocidadNormal
		activar.Text = "ACTIVAR SUPER VELOCIDAD"
	end
end)

mas.MouseButton1Click:Connect(function()
	velocidadActual += 5
	if activado then hum.WalkSpeed = velocidadActual end
end)

menos.MouseButton1Click:Connect(function()
	velocidadActual = math.max(5, velocidadActual - 5)
	if activado then hum.WalkSpeed = velocidadActual end
end)

-- Abrir / cerrar menú
toggle.MouseButton1Click:Connect(function()
	menuAbierto = not menuAbierto
	frame.Visible = menuAbierto
	toggle.Text = menuAbierto and "+" or "≡"
end)

-- Anti reset
player.CharacterAdded:Connect(function(c)
	char = c
	hum = char:WaitForChild("Humanoid")
	task.wait(0.2)
	if activado then
		hum.WalkSpeed = velocidadActual
	end
end)
