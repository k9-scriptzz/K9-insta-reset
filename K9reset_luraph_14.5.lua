if not game:IsLoaded() then game.Loaded:Wait() end
task.spawn(function()
local __obf_1 = {}
local __obf_2 = setmetatable({}, {__index = function(self, k) return rawget(self, k) or error("Access denied") end})
local __obf_3 = {}
local function __obf_encode_string(str)
    local result = ""
    for i = 1, #str do
        result = result .. string.format("%d,", string.byte(str:sub(i, i)))
    end
    return result
end
local function __obf_decode_string(encoded)
    local result = ""
    for byte_str in encoded:gmatch("[^,]+") do
        if byte_str ~= "" then
            result = result .. string.char(tonumber(byte_str))
        end
    end
    return result
end
local __obf_strings = {}
__obf_strings[1] = "80,108,97,121,101,114,115," -- Players
__obf_strings[2] = "85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101," -- UserInputService
__obf_strings[3] = "84,119,101,101,110,83,101,114,118,105,99,101," -- TweenService
__obf_strings[4] = "72,116,116,112,83,101,114,118,105,99,101," -- HttpService
__obf_strings[5] = "107,57,114,101,115,101,116,99,102,103,46,106,115,111,110," -- k9resetcfg.json
__obf_strings[6] = "84," -- T
__obf_strings[7] = "102,56,56,56,101,101,54,101,45,99,56,54,100,45,52,54,101,49,45,57,51,100,55,45,48,54,51,57,100,54,54,51,53,100,52,50," -- f888ee6e-c86d-46e1-93d7-0639d6635d42
__obf_strings[8] = "66,108,111,115,115,111,109,82,101,115,101,116,71,117,105," -- BlossomResetGui
__obf_strings[9] = "75,57,32,82,69,83,69,84," -- K9 RESET
__obf_strings[10] = "82,101,115,101,116," -- Reset
__obf_strings[11] = "82,69,83,69,84," -- RESET
__obf_strings[12] = "82,69,83,69,84,32,79,78,32,77,69,68,85,83,65," -- RESET ON MEDUSA
__obf_strings[13] = "75,57,32,80,82,73,77,69,32,73,83,32,72,69,82,69," -- K9 PRIME IS HERE
__obf_strings[14] = "82,69,47," -- RE/
__obf_strings[15] = "98,97,108,108,111,111,110," -- balloon
__obf_strings[16] = "72,101,97,100," -- Head
__obf_strings[17] = "65,110,99,104,111,114,101,100," -- Anchored
__obf_strings[18] = "85,112,112,101,114,84,111,114,115,111," -- UpperTorso
__obf_strings[19] = "79,78," -- ON
__obf_strings[20] = "79,70,70," -- OFF
__obf_strings[21] = "77,79,66,73,76,69," -- MOBILE
__obf_strings[22] = "80,67," -- PC
__obf_strings[23] = "46,46,46," -- ...
__obf_strings[24] = "80,108,97,121,101,114,71,117,105," -- PlayerGui
local function __obf_s(idx)
    return __obf_decode_string(__obf_strings[idx])
end
local __obf_services = {
    Players = game:GetService(__obf_s(1)),
    UserInput = game:GetService(__obf_s(2)),
    Tween = game:GetService(__obf_s(3)),
    Http = game:GetService(__obf_s(4))
}
local __obf_lp = __obf_services.Players.LocalPlayer
if not __obf_lp.Character then __obf_lp.CharacterAdded:Wait() end
local __obf_cfg_file = __obf_s(5)
local __obf_guid = __obf_s(7)
local __obf_default_config = {
    resetKey = __obf_s(6),
    mobileMode = __obf_services.UserInput.TouchEnabled and not __obf_services.UserInput.KeyboardEnabled,
    medusaOn = false,
    posX = 0,
    posY = 80
}
local __obf_config = {}
local __obf_save_queued = false
local function __obf_load_config()
    if isfile and isfile(__obf_cfg_file) then
        local ok, data = pcall(function()
            return __obf_services.Http:JSONDecode(readfile(__obf_cfg_file))
        end)
        if ok and type(data) == "table" then
            for k, v in pairs(__obf_default_config) do
                __obf_config[k] = data[k] ~= nil and data[k] or v
            end
            return
        end
    end
    for k, v in pairs(__obf_default_config) do
        __obf_config[k] = v
    end
end
__obf_load_config()
local function __obf_queue_save()
    if __obf_save_queued then return end
    __obf_save_queued = true
    task.delay(1, function()
        __obf_save_queued = false
        if writefile then
            pcall(function()
                writefile(__obf_cfg_file, __obf_services.Http:JSONEncode(__obf_config))
            end)
        end
    end)
end
local __obf_colors = {
    blue = Color3.fromRGB(65, 175, 255),
    blue_dim = Color3.fromRGB(38, 128, 210),
    card_bg = Color3.fromRGB(8, 12, 24),
    hdr_bg = Color3.fromRGB(12, 16, 32),
    row_bg = Color3.fromRGB(10, 14, 28),
    border = Color3.fromRGB(28, 62, 110),
    text_w = Color3.fromRGB(255, 255, 255),
    foot_c = Color3.fromRGB(55, 88, 140),
    med_on = Color3.fromRGB(52, 218, 88),
    med_off = Color3.fromRGB(210, 52, 52)
}
local __obf_layout = {hdr = 38, pad = 8, pc = 30, big = 44, med = 30, foot = 16, cw = 260}
local function __obf_random_string(len)
    local chars = "abcdefghijklmnopqrstuvwxyz"
    local result = ""
    len = len or math.random(8, 16)
    for i = 1, len do
        result = result .. chars:sub(math.random(1, #chars), 1)
    end
    return result
end
local function __obf_corner(obj, r)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, r)
    corner.Parent = obj
end
local function __obf_stroke(obj, thick, color, alpha)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or __obf_colors.border
    stroke.Thickness = thick or 1.5
    stroke.Transparency = alpha or 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = obj
    return stroke
end
local function __obf_label(parent, props)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Selectable = false
    for k, v in pairs(props) do label[k] = v end
    label.Parent = parent
    return label
end
local function __obf_med_y(mob)
    return __obf_layout.hdr + __obf_layout.pad + (mob and __obf_layout.big or __obf_layout.pc) + __obf_layout.pad
end
local function __obf_foot_y(mob)
    return __obf_med_y(mob) + __obf_layout.med + __obf_layout.pad
end
local function __obf_card_h(mob)
    return __obf_foot_y(mob) + __obf_layout.foot + __obf_layout.pad
end
local __obf_player_gui = __obf_lp:WaitForChild(__obf_s(24))
if __obf_player_gui:FindFirstChild(__obf_s(8)) then
    __obf_player_gui:FindFirstChild(__obf_s(8)):Destroy()
end
local __obf_screen_gui = Instance.new("ScreenGui")
__obf_screen_gui.Name = __obf_s(8)
__obf_screen_gui.ResetOnSpawn = false
__obf_screen_gui.DisplayOrder = 2147483647
__obf_screen_gui.Parent = __obf_player_gui
local __obf_is_mobile = __obf_config.mobileMode
local __obf_card = Instance.new("Frame")
__obf_card.Name = __obf_random_string()
__obf_card.Size = UDim2.new(0, __obf_layout.cw, 0, __obf_card_h(__obf_is_mobile))
__obf_card.AnchorPoint = Vector2.new(0.5, 0)
__obf_card.Position = UDim2.new(0.5, __obf_config.posX, 0, __obf_config.posY)
__obf_card.BackgroundColor3 = __obf_colors.card_bg
__obf_card.BorderSizePixel = 0
__obf_card.ClipsDescendants = false
__obf_card.Parent = __obf_screen_gui
__obf_corner(__obf_card, 10)
__obf_stroke(__obf_card, 1.5, __obf_colors.border, 0.35)
local __obf_header = Instance.new("Frame")
__obf_header.Name = __obf_random_string()
__obf_header.Size = UDim2.new(1, 0, 0, __obf_layout.hdr)
__obf_header.BackgroundColor3 = __obf_colors.hdr_bg
__obf_header.BorderSizePixel = 0
__obf_header.Parent = __obf_card
__obf_corner(__obf_header, 10)
local __obf_hfill = Instance.new("Frame")
__obf_hfill.Size = UDim2.new(1, 0, 0, 10)
__obf_hfill.Position = UDim2.new(0, 0, 1, -10)
__obf_hfill.BackgroundColor3 = __obf_colors.hdr_bg
__obf_hfill.BorderSizePixel = 0
__obf_hfill.ZIndex = 2
__obf_hfill.Parent = __obf_header
local __obf_sep = Instance.new("Frame")
__obf_sep.Size = UDim2.new(1, 0, 0, 1)
__obf_sep.Position = UDim2.new(0, 0, 0, __obf_layout.hdr)
__obf_sep.BackgroundColor3 = __obf_colors.border
__obf_sep.BackgroundTransparency = 0.5
__obf_sep.BorderSizePixel = 0
__obf_sep.Parent = __obf_card
__obf_label(__obf_header, {
    Position = UDim2.new(0, 12, 0, 0),
    Size = UDim2.new(1, -92, 1, 0),
    Text = __obf_s(9),
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = __obf_colors.text_w,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3
})
local __obf_mode_btn = Instance.new("TextButton")
__obf_mode_btn.Size = UDim2.new(0, 72, 0, 24)
__obf_mode_btn.Position = UDim2.new(1, -80, 0.5, 0)
__obf_mode_btn.AnchorPoint = Vector2.new(0, 0.5)
__obf_mode_btn.BackgroundColor3 = __obf_colors.blue
__obf_mode_btn.BorderSizePixel = 0
__obf_mode_btn.Font = Enum.Font.GothamBold
__obf_mode_btn.TextSize = 11
__obf_mode_btn.TextColor3 = __obf_colors.text_w
__obf_mode_btn.AutoButtonColor = false
__obf_mode_btn.ZIndex = 4
__obf_mode_btn.Parent = __obf_header
__obf_corner(__obf_mode_btn, 6)
local __obf_pc_row = Instance.new("Frame")
__obf_pc_row.Name = __obf_random_string()
__obf_pc_row.Size = UDim2.new(1, -16, 0, __obf_layout.pc)
__obf_pc_row.Position = UDim2.new(0, 8, 0, __obf_layout.hdr + __obf_layout.pad)
__obf_pc_row.BackgroundColor3 = __obf_colors.row_bg
__obf_pc_row.BorderSizePixel = 0
__obf_pc_row.Parent = __obf_card
__obf_corner(__obf_pc_row, 6)
__obf_stroke(__obf_pc_row, 1, __obf_colors.border, 0.45)
__obf_label(__obf_pc_row, {
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -80, 1, 0),
    Text = __obf_s(10),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = __obf_colors.text_w,
    TextXAlignment = Enum.TextXAlignment.Left
})
local __obf_key_btn = Instance.new("TextButton")
__obf_key_btn.Size = UDim2.new(0, 62, 0, 22)
__obf_key_btn.Position = UDim2.new(1, -8, 0.5, 0)
__obf_key_btn.AnchorPoint = Vector2.new(1, 0.5)
__obf_key_btn.BackgroundColor3 = __obf_colors.blue
__obf_key_btn.BorderSizePixel = 0
__obf_key_btn.Font = Enum.Font.GothamBold
__obf_key_btn.TextSize = 12
__obf_key_btn.TextColor3 = __obf_colors.text_w
__obf_key_btn.AutoButtonColor = false
__obf_key_btn.Text = __obf_config.resetKey
__obf_key_btn.Parent = __obf_pc_row
__obf_corner(__obf_key_btn, 5)
local __obf_big_btn = Instance.new("TextButton")
__obf_big_btn.Size = UDim2.new(1, -16, 0, __obf_layout.big)
__obf_big_btn.Position = UDim2.new(0, 8, 0, __obf_layout.hdr + __obf_layout.pad)
__obf_big_btn.BackgroundColor3 = __obf_colors.blue
__obf_big_btn.BorderSizePixel = 0
__obf_big_btn.Font = Enum.Font.GothamBold
__obf_big_btn.TextSize = 18
__obf_big_btn.TextColor3 = __obf_colors.text_w
__obf_big_btn.AutoButtonColor = false
__obf_big_btn.Text = __obf_s(11)
__obf_big_btn.Parent = __obf_card
__obf_corner(__obf_big_btn, 8)
__obf_stroke(__obf_big_btn, 1.5, Color3.fromRGB(110, 205, 255), 0.35)
local __obf_med_row = Instance.new("Frame")
__obf_med_row.Name = __obf_random_string()
__obf_med_row.Size = UDim2.new(1, -16, 0, __obf_layout.med)
__obf_med_row.Position = UDim2.new(0, 8, 0, __obf_med_y(__obf_is_mobile))
__obf_med_row.BackgroundColor3 = __obf_colors.row_bg
__obf_med_row.BorderSizePixel = 0
__obf_med_row.Parent = __obf_card
__obf_corner(__obf_med_row, 6)
__obf_stroke(__obf_med_row, 1, __obf_colors.border, 0.45)
__obf_label(__obf_med_row, {
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -72, 1, 0),
    Text = __obf_s(12),
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextColor3 = __obf_colors.text_w,
    TextXAlignment = Enum.TextXAlignment.Left
})
local __obf_med_btn = Instance.new("TextButton")
__obf_med_btn.Size = UDim2.new(0, 48, 0, 20)
__obf_med_btn.Position = UDim2.new(1, -8, 0.5, 0)
__obf_med_btn.AnchorPoint = Vector2.new(1, 0.5)
__obf_med_btn.BorderSizePixel = 0
__obf_med_btn.Font = Enum.Font.GothamBold
__obf_med_btn.TextSize = 11
__obf_med_btn.TextColor3 = __obf_colors.text_w
__obf_med_btn.AutoButtonColor = false
__obf_med_btn.Parent = __obf_med_row
__obf_corner(__obf_med_btn, 5)
local __obf_footer_lbl = __obf_label(__obf_card, {
    Position = UDim2.new(0, 0, 0, __obf_foot_y(__obf_is_mobile)),
    Size = UDim2.new(1, 0, 0, __obf_layout.foot),
    Text = __obf_s(13),
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextColor3 = __obf_colors.foot_c,
    TextXAlignment = Enum.TextXAlignment.Center
})
local __obf_reset_remote = nil
local __obf_insta_reset_cooldown = false
local __obf_listening_for_key = false
local __obf_orig_fire
__obf_orig_fire = hookfunction(Instance.new("RemoteEvent").FireServer, newcclosure(function(self, ...)
    if not __obf_reset_remote and self.Name:sub(1, 3) == __obf_s(14) then
        __obf_reset_remote = self
    end
    return __obf_orig_fire(self, ...)
end))
local function __obf_insta_reset()
    if __obf_insta_reset_cooldown or not __obf_reset_remote then return end
    __obf_insta_reset_cooldown = true
    local __obf_old_char = __obf_lp.Character
    task.spawn(function()
        while __obf_lp.Character == __obf_old_char do
            pcall(function()
                __obf_reset_remote:FireServer(__obf_guid, __obf_lp, __obf_s(15))
            end)
            task.wait()
        end
        __obf_insta_reset_cooldown = false
    end)
end
local __obf_medusa_enabled = false
local __obf_med_conns = {}
local function __obf_set_medusa(v)
    __obf_medusa_enabled = v
    __obf_config.medusaOn = v
    __obf_med_btn.Text = v and __obf_s(19) or __obf_s(20)
    __obf_med_btn.BackgroundColor3 = v and __obf_colors.med_on or __obf_colors.med_off
    __obf_queue_save()
end
local function __obf_hook_character(char)
    for _, c in ipairs(__obf_med_conns) do c:Disconnect() end
    table.clear(__obf_med_conns)
    local function __obf_try_reset(part)
        if part and part.Anchored and __obf_medusa_enabled then
            task.spawn(__obf_insta_reset)
        end
    end
    local head = char:WaitForChild(__obf_s(16), 5)
    if head then
        table.insert(__obf_med_conns,
            head:GetPropertyChangedSignal(__obf_s(17)):Connect(function()
                __obf_try_reset(head)
            end)
        )
    end
    local torso = char:WaitForChild(__obf_s(18), 5)
    if torso then
        table.insert(__obf_med_conns,
            torso:GetPropertyChangedSignal(__obf_s(17)):Connect(function()
                __obf_try_reset(torso)
            end)
        )
    end
end
if __obf_lp.Character then __obf_hook_character(__obf_lp.Character) end
__obf_lp.CharacterAdded:Connect(function(char)
    task.wait(0.1)
    __obf_hook_character(char)
end)
__obf_med_btn.MouseButton1Click:Connect(function()
    __obf_set_medusa(not __obf_medusa_enabled)
end)
local function __obf_apply_mode(mob, animate)
    local new_size = UDim2.new(0, __obf_layout.cw, 0, __obf_card_h(mob))
    if animate then
        __obf_services.Tween:Create(__obf_card, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {Size = new_size}):Play()
    else
        __obf_card.Size = new_size
    end
    __obf_med_row.Position = UDim2.new(0, 8, 0, __obf_med_y(mob))
    __obf_footer_lbl.Position = UDim2.new(0, 0, 0, __obf_foot_y(mob))
    __obf_pc_row.Visible = not mob
    __obf_big_btn.Visible = mob
    __obf_mode_btn.Text = mob and __obf_s(21) or __obf_s(22)
    if __obf_listening_for_key then
        __obf_listening_for_key = false
        __obf_key_btn.Text = __obf_config.resetKey
        __obf_key_btn.BackgroundColor3 = __obf_colors.blue
    end
end
__obf_mode_btn.MouseButton1Click:Connect(function()
    __obf_config.mobileMode = not __obf_config.mobileMode
    __obf_apply_mode(__obf_config.mobileMode, true)
    __obf_queue_save()
end)
__obf_big_btn.MouseButton1Click:Connect(function()
    __obf_services.Tween:Create(__obf_big_btn, TweenInfo.new(0.08), {BackgroundColor3 = __obf_colors.blue_dim}):Play()
    task.delay(0.14, function()
        __obf_services.Tween:Create(__obf_big_btn, TweenInfo.new(0.12), {BackgroundColor3 = __obf_colors.blue}):Play()
    end)
    __obf_insta_reset()
end)
__obf_key_btn.MouseButton1Click:Connect(function()
    if __obf_listening_for_key then return end
    __obf_listening_for_key = true
    __obf_key_btn.Text = __obf_s(23)
    __obf_key_btn.BackgroundColor3 = __obf_colors.blue_dim
end)
__obf_services.UserInput.InputBegan:Connect(function(input, gpe)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if __obf_listening_for_key then
        __obf_listening_for_key = false
        __obf_config.resetKey = input.KeyCode.Name
        __obf_key_btn.Text = __obf_config.resetKey
        __obf_key_btn.BackgroundColor3 = __obf_colors.blue
        __obf_queue_save()
        return
    end
    if gpe then return end
    if not __obf_config.mobileMode and input.KeyCode.Name == __obf_config.resetKey then
        __obf_insta_reset()
    end
end)
local __obf_dragging = false
local __obf_drag_start, __obf_start_pos
__obf_header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        __obf_dragging = true
        __obf_drag_start = input.Position
        __obf_start_pos = __obf_card.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                __obf_dragging = false
                __obf_config.posX = __obf_card.Position.X.Offset
                __obf_config.posY = __obf_card.Position.Y.Offset
                __obf_queue_save()
            end
        end)
    end
end)
__obf_services.UserInput.InputChanged:Connect(function(input)
    if not __obf_dragging then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - __obf_drag_start
        __obf_card.Position = UDim2.new(
            __obf_start_pos.X.Scale, __obf_start_pos.X.Offset + d.X,
            __obf_start_pos.Y.Scale, __obf_start_pos.Y.Offset + d.Y
        )
    end
end)
__obf_apply_mode(__obf_config.mobileMode, false)
__obf_set_medusa(__obf_config.medusaOn)
end)