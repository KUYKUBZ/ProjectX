local Atlas = loadstring(game:HttpGet("https://github.com/KUYKUBZ/ProjectX/raw/refs/heads/main/Atlas/Atlas.lua"))()

-- สร้าง Window หลัก
local Window = Atlas:CreateWindow({
    Title = "Atlas Example",
    Subtitle = "My first interface",
    Icon = "Lucide:house",
    Width = 600,
    Height = 340,
    Scale = 1,
    MenuKey = "RightShift",
    Notifications = true,
    KeybindList = true,
    Watermark = "Atlas Example",
    StatBar = true,
    ConfigFolder = "MyProject",
    Theme = {
    bg = "#101820",
    head = "#192734",
    line = "#304454",
    ctl = "#203443",
    hover = "#34566B",

    white = "#FFFFFF",
    light = "#55C8FF",
    text = "#EAF6FF",
    mid = "#C5D8E8",
    dim = "#B8C7D6",
    off = "#AAB8C5",
},
})

-- สร้าง Tab
local MainTab = Window:AddTab({
    Name = "Main",
    Icon = "dashboard",
})

-- สร้าง Card ฝั่งซ้าย
local MainCard = MainTab:AddCard({
    Title = "Main Controls",
    Icon = "settings",
    Side = "Left",
})

-- Toggle
local Enabled = MainCard:AddToggle({
    Name = "Enabled",
    Description = "Turn the feature on or off",
    Default = false,
    Flag = "enabled",
    Callback = function(value)
        print("Enabled:", value)
    end,
})

-- Checkbox
local Checked = MainCard:AddCheckbox({
    Name = "Checkbox",
    Description = "Example checkbox",
    Default = true,
    Flag = "checkbox",
    Callback = function(value)
        print("Checked:", value)
    end,
})

-- Slider
local Volume = MainCard:AddSlider({
    Name = "Volume",
    Description = "Adjust the value",
    Min = 0,
    Max = 100,
    Default = 50,
    Increment = 5,
    Flag = "volume",
    Callback = function(value)
        print("Volume:", value)
    end,
})

-- Dropdown (เลือกได้ค่าเดียว)
local Difficulty = MainCard:AddDropdown({
    Name = "Difficulty",
    Description = "Choose a difficulty",
    Options = { "Easy", "Normal", "Hard" },
    Multi = false,
    Default = "Normal",
    Flag = "difficulty",
    Callback = function(value)
        print("Selected:", value)
    end,
})

-- Dropdown (เลือกได้หลายค่า)
local ExtraOptions = MainCard:AddDropdown({
    Name = "Extra Options",
    Description = "Select multiple options",
    Options = { "Option A", "Option B", "Option C" },
    Multi = true,
    Default = { "Option A" },
    Flag = "extra_options",
    Callback = function(values)
        print("Selected options:", table.concat(values, ", "))
    end,
})

-- ColorPicker
local Accent = MainCard:AddColorPicker({
    Name = "Accent Color",
    Description = "Choose a color",
    Default = Color3.fromRGB(69, 149, 230),
    Flag = "accent",
    Callback = function(color)
        print("Color:", color)
    end,
})

-- Input
local PlayerName = MainCard:AddInput({
    Name = "Player name",
    Description = "Enter a name",
    Placeholder = "Type here...",
    Default = "",
    Flag = "player_name",
    Callback = function(value)
        print("Input:", value)
    end,
})

-- Keybind
local ActionKey = MainCard:AddKeybind({
    Name = "Action key",
    Description = "Press a key to bind it",
    Default = "F",
    Flag = "action_key",
    Save = true,
    Changed = function(key)
        print("Key changed:", key)
    end,
    Callback = function(key)
        print("Action pressed:", key)
    end,
})

-- Button
MainCard:AddButton({
    Name = "Run",
    Description = "Run the example callback",
    Text = "Execute",
    Badge = "BETA",
    Callback = function()
        print("Button pressed")

        -- ตัวอย่างการใช้ Get/Set ผ่าน Flags
        print("Current enabled:", Window.Flags.enabled:Get())
        Window.Flags.enabled:Set(not Window.Flags.enabled:Get())

        -- ตัวอย่างการแจ้งเตือน
        Window:Notify({
            Title = "Atlas",
            Text = "Button clicked!",
            Type = "success",
        })
    end,
})

-- Separator
MainCard:AddSeparator("Advanced")

-- ตั้งค่า StatBar
Window:SetStatBar({
    Avatar = true,
    Name = true,
    FPS = true,
    Ping = false,
    Time = true,
})

-- ตั้งค่า Keybind List
Window:SetKeybindList(true)

-- เพิ่มแท็บ Settings (สร้างอัตโนมัติ)
Window:AddSettingsTab({
    Name = "Settings",
    Icon = "tune",
})

-- ลงทะเบียน callback เมื่อ UI ถูก unload
Window:OnUnload(function()
    print("Atlas UI unloaded")
end)

-- แจ้งเตือนเมื่อโหลดเสร็จ
Window:Notify({
    Title = "Atlas",
    Text = "Example UI loaded successfully",
    Type = "info",
})

-- หากต้องการทดสอบการบันทึก/โหลด config
-- Window:SaveConfig("my_config")
-- Window:LoadConfig("my_config")

-- หากต้องการปิด UI
-- Window:Unload()
