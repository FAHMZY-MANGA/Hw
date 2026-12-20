local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local lp = Players.LocalPlayer

-- Ganti dengan URL raw skrip milikmu sendiri
local SCRIPT_URL = "https://raw.githubusercontent.com/FAHMZY-MANGA/Hw/refs/heads/main/nama_file_kamu.lua"

local function getGuiParent()
	if gethui then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok, cg = pcall(function()
		local f = Instance.new("Folder", CoreGui)
		f:Destroy()
		return CoreGui
	end)
	if ok then return CoreGui end
	return lp:WaitForChild("PlayerGui")
end

local function showLoaderAndRun()
	local parent = getGuiParent()
	local old = parent:FindFirstChild("FahmzyLoaderGui")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "FahmzyLoaderGui"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 999
	gui.Parent = parent

	-- Card utama
	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0)
	card.Position = UDim2.new(0.5, 0, 0, -100)
	card.Size = UDim2.fromOffset(320, 88)
	card.BackgroundColor3 = Color3.fromRGB(14, 18, 28)
	card.BorderSizePixel = 0
	card.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(56, 189, 248)
	stroke.Thickness = 1.8
	stroke.Parent = card

	-- Judul
	local title = Instance.new("TextLabel")
	title.Position = UDim2.fromOffset(16, 12)
	title.Size = UDim2.new(1, -32, 0, 22)
	title.BackgroundTransparency = 1
	title.Text = "Fahmzy Hub"
	title.TextColor3 = Color3.fromRGB(240, 248, 255)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.Parent = card

	-- Status teks
	local status = Instance.new("TextLabel")
	status.Position = UDim2.fromOffset(16, 36)
	status.Size = UDim2.new(1, -32, 0, 18)
	status.BackgroundTransparency = 1
	status.Text = "Memuat script..."
	status.TextColor3 = Color3.fromRGB(148, 163, 184)
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Font = Enum.Font.GothamMedium
	status.TextSize = 12
	status.Parent = card

	-- Background progress bar
	local barBg = Instance.new("Frame")
	barBg.Position = UDim2.fromOffset(16, 62)
	barBg.Size = UDim2.new(1, -32, 0, 8)
	barBg.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
	barBg.BorderSizePixel = 0
	barBg.Parent = card

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = barBg

	-- Isi progress bar
	local barFill = Instance.new("Frame")
	barFill.Size = UDim2.new(0, 0, 1, 0)
	barFill.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
	barFill.BorderSizePixel = 0
	barFill.Parent = barBg

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(1, 0)
	fillCorner.Parent = barFill

	-- Animasi masuk
	TweenService:Create(
		card,
		TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Position = UDim2.new(0.5, 0, 0, 24) }
	):Play()

	TweenService:Create(
		barFill,
		TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Size = UDim2.new(0.5, 0, 1, 0) }
	):Play()

	task.wait(0.6)

	-- Ambil dan jalankan skrip milikmu
	local ok, err = pcall(function()
		local source = game:HttpGet(SCRIPT_URL)
		if not source or #source < 5 then
			error("Isi file kosong atau tidak ditemukan")
		end
		local fn, compileErr = loadstring(source)
		if not fn then
			error("Syntax error: " .. tostring(compileErr))
		end
		fn()
	end)

	if ok then
		status.Text = "Berhasil dimuat!"
		status.TextColor3 = Color3.fromRGB(74, 222, 128)
		barFill.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
		TweenService:Create(barFill, TweenInfo.new(0.3), { Size = UDim2.new(1, 0, 1, 0) }):Play()
	else
		status.Text = "Gagal: " .. tostring(err)
		status.TextColor3 = Color3.fromRGB(248, 113, 113)
		barFill.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
	end

	task.wait(2.5)

	-- Animasi keluar
	local out = TweenService:Create(
		card,
		TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Position = UDim2.new(0.5, 0, 0, -100) }
	)
	out:Play()
	out.Completed:Connect(function()
		gui:Destroy()
	end)
end

showLoaderAndRun()
