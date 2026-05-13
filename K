local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "SistemaNotas"

local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0,420,0,320)
Main.Position = UDim2.new(0.5,-210,0.5,-160)
Main.BackgroundColor3 = Color3.fromRGB(25,25,25)
Main.Active = true
Main.Draggable = true

local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundColor3 = Color3.fromRGB(35,35,35)
Title.Text = "📒 Sistema de Notas"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true

local AddButton = Instance.new("TextButton")
AddButton.Parent = Main
AddButton.Size = UDim2.new(0,40,0,40)
AddButton.Position = UDim2.new(1,-45,0,0)
AddButton.Text = "+"
AddButton.TextScaled = true
AddButton.BackgroundColor3 = Color3.fromRGB(0,170,0)
AddButton.TextColor3 = Color3.new(1,1,1)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = Main
Scroll.Size = UDim2.new(1,-10,1,-50)
Scroll.Position = UDim2.new(0,5,0,45)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 6
Scroll.CanvasSize = UDim2.new(0,0,0,0)

local Layout = Instance.new("UIListLayout")
Layout.Parent = Scroll
Layout.Padding = UDim.new(0,10)

local function atualizarCanvas()
	Scroll.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y + 10)
end

local totalNotas = 0

local function criarNota()
	totalNotas += 1

	local NotaFrame = Instance.new("Frame")
	NotaFrame.Parent = Scroll
	NotaFrame.Size = UDim2.new(1,-10,0,210)
	NotaFrame.BackgroundColor3 = Color3.fromRGB(40,40,40)

	local Barra = Instance.new("Frame")
	Barra.Parent = NotaFrame
	Barra.Size = UDim2.new(1,0,0,35)
	Barra.BackgroundColor3 = Color3.fromRGB(55,55,55)

	-- Nome da nota
	local NomeBox = Instance.new("TextBox")
	NomeBox.Parent = Barra
	NomeBox.Size = UDim2.new(0.5,0,1,0)
	NomeBox.Position = UDim2.new(0,5,0,0)
	NomeBox.BackgroundTransparency = 1
	NomeBox.Text = "Nota "..totalNotas
	NomeBox.TextColor3 = Color3.new(1,1,1)
	NomeBox.TextScaled = true
	NomeBox.ClearTextOnFocus = false

	-- Botão minimizar
	local Minimizar = Instance.new("TextButton")
	Minimizar.Parent = Barra
	Minimizar.Size = UDim2.new(0,35,0,35)
	Minimizar.Position = UDim2.new(1,-80,0,0)
	Minimizar.Text = "-"
	Minimizar.TextScaled = true
	Minimizar.BackgroundColor3 = Color3.fromRGB(200,140,0)
	Minimizar.TextColor3 = Color3.new(1,1,1)

	-- Botão apagar
	local Apagar = Instance.new("TextButton")
	Apagar.Parent = Barra
	Apagar.Size = UDim2.new(0,35,0,35)
	Apagar.Position = UDim2.new(1,-40,0,0)
	Apagar.Text = "X"
	Apagar.TextScaled = true
	Apagar.BackgroundColor3 = Color3.fromRGB(170,0,0)
	Apagar.TextColor3 = Color3.new(1,1,1)

	-- Caixa da anotação
	local Caixa = Instance.new("TextBox")
	Caixa.Parent = NotaFrame
	Caixa.Size = UDim2.new(1,-10,1,-45)
	Caixa.Position = UDim2.new(0,5,0,40)
	Caixa.BackgroundColor3 = Color3.fromRGB(60,60,60)
	Caixa.TextColor3 = Color3.new(1,1,1)
	Caixa.PlaceholderText = "Digite sua anotação..."
	Caixa.Text = ""
	Caixa.TextSize = 18
	Caixa.MultiLine = true
	Caixa.ClearTextOnFocus = false
	Caixa.TextWrapped = true
	Caixa.TextXAlignment = Enum.TextXAlignment.Left
	Caixa.TextYAlignment = Enum.TextYAlignment.Top

	local aberto = true

	Minimizar.MouseButton1Click:Connect(function()
		aberto = not aberto

		if aberto then
			Caixa.Visible = true
			NotaFrame.Size = UDim2.new(1,-10,0,210)
			Minimizar.Text = "-"
		else
			Caixa.Visible = false
			NotaFrame.Size = UDim2.new(1,-10,0,35)
			Minimizar.Text = "+"
		end

		atualizarCanvas()
	end)

	Apagar.MouseButton1Click:Connect(function()
		NotaFrame:Destroy()
		atualizarCanvas()
	end)

	atualizarCanvas()
end

AddButton.MouseButton1Click:Connect(function()
	criarNota()
end)

criarNota()
