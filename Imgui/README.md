Roblox GUI Library สร้างโดย Singularity และปรับแต่งเพิ่มเติมโดย KUYKUBZ รองรับการสร้าง Window, Tab, Folder และ Elements โดยสามารถเพิ่ม Elements ลงบน Window ได้โดยตรงโดยไม่จำเป็นต้องสร้าง Tab ก่อน

Features

- Window และ Tab Management
- เพิ่ม Elements ลง Window โดยตรง
- Folder รองรับ Elements ทุกประเภท
- Default Values สำหรับ Elements
- Dropdown รองรับการกำหนดรายการผ่าน Table
- Slider รองรับ Step เช่น "1", "10", "0.1", "0.01"
- Slider รองรับ Mouse และ Touch
- Window Resize รองรับ Touch
- Get / Set สำหรับ Elements ที่รองรับ
- รองรับ Callback
- UI Toggle ด้วย Keybind

---

1. Installation

local library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/KUYKUBZ/ProjectX/refs/heads/main/Imgui/src.luau"
))()

2. Create Window

local Window = library:AddWindow("My Script", {
    main_color = Color3.fromRGB(41, 74, 122),
    min_size = Vector2.new(400, 300),
    toggle_key = Enum.KeyCode.RightShift,
    can_resize = true
})

Window Options

Option| Type| Default
main_color| Color3| Library Default
min_size| Vector2| Library Default
toggle_key| Enum.KeyCode| RightShift
can_resize| boolean| true

3. Library Methods

Method| Description
"library:AddWindow(title, options)"| สร้าง Window
"library:FormatWindows()"| จัดเรียง Window

4. Window Methods

Method| Description
"Window:AddTab(name)"| สร้าง Tab
"Window:AddLabel(...)"| สร้าง Label
"Window:AddButton(...)"| สร้าง Button
"Window:AddSwitch(...)"| สร้าง Switch
"Window:AddTextBox(...)"| สร้าง TextBox
"Window:AddSlider(...)"| สร้าง Slider
"Window:AddKeybind(...)"| สร้าง Keybind
"Window:AddDropdown(...)"| สร้าง Dropdown
"Window:AddColorPicker(...)"| สร้าง ColorPicker
"Window:AddConsole(...)"| สร้าง Console
"Window:AddHorizontalAlignment()"| สร้าง Horizontal Row
"Window:AddFolder(name)"| สร้าง Folder

Window สามารถเรียกใช้ Element Methods ได้โดยตรงโดยไม่ต้องสร้าง Tab ก่อน

5. Tab Methods

local MainTab = Window:AddTab("Main")
MainTab:Show()

"Show()" ใช้แสดง Tab ที่ต้องการและซ่อน Tab อื่น

Tab รองรับ Element Methods ทั้งหมดเช่นเดียวกับ Window

---

Elements

6. Label

สร้างข้อความ สามารถขึ้นบรรทัดใหม่ได้ด้วย "\n"

local Label = MainTab:AddLabel("Status: Ready")

Label:Set("Status: Running")
Label:SetColor(Color3.fromRGB(0, 255, 0))
Label:SetVisible(true)

print(Label:Get())

Methods

Method| Description
"Set(text)"| เปลี่ยนข้อความ
"Get()"| อ่านข้อความ
"SetColor(color)"| เปลี่ยนสี
"SetVisible(bool)"| ซ่อน / แสดง

7. Button

MainTab:AddButton("Click Me", function()
    print("Button Clicked!")
end)

8. Switch

local Switch = MainTab:AddSwitch("Auto Farm", function(state)
    print("Auto Farm:", state)
end, false)

Switch:Set(true)

Default

local Switch = MainTab:AddSwitch("Enabled", function(state)
    print(state)
end, true)

Methods

Method| Description
"Set(bool)"| กำหนดสถานะ

9. TextBox

local TextBox = MainTab:AddTextBox("Username", function(text)
    print(text)
end, {
    default = "Player",
    clear = false
})

Options

Option| Description
default| ข้อความเริ่มต้น
clear| ล้างข้อความหลังส่ง

Default ของ "clear" คือ "true"

10. Slider

Slider รองรับการกำหนด Minimum, Maximum, Default และ Step

Step = 1

local Slider = MainTab:AddSlider("Speed", function(value)
    print(value)
end, {
    min = 0,
    max = 100,
    default = 50,
    step = 1,
    readonly = false
})

Step = 10

local Slider = MainTab:AddSlider("Speed", function(value)
    print(value)
end, {
    min = 0,
    max = 100,
    default = 50,
    step = 10
})

Step = 0.1

local Slider = MainTab:AddSlider("Precision", function(value)
    print(value)
end, {
    min = 0,
    max = 10,
    default = 1,
    step = 0.1
})

Step = 0.01

local Slider = MainTab:AddSlider("Accuracy", function(value)
    print(value)
end, {
    min = 0,
    max = 1,
    default = 0.5,
    step = 0.01
})

Slider Options

Option| Description
min| ค่าต่ำสุด
max| ค่าสูงสุด
default| ค่าเริ่มต้น
step| ระยะการเพิ่ม / ลด
readonly| กำหนดสถานะ Read Only

Slider Methods

Slider:Set(50)

ใช้กำหนดตำแหน่ง Slider ตาม API ของ Library

11. Dropdown

Dropdown รองรับการใส่รายการผ่าน Table โดยไม่ต้องเรียก "Add()" ทีละรายการ

Table Format

local Dropdown = MainTab:AddDropdown("Select Number", function(value)
    print("Selected:", value)
end, {
    1, 2, 3, 4
})

String Options

local Dropdown = MainTab:AddDropdown("Select Weapon", function(value)
    print(value)
end, {
    "Sword",
    "Gun",
    "Bow",
    "Knife"
})

Default Selection

local Dropdown = MainTab:AddDropdown("Select", function(value)
    print(value)
end, {
    items = {1, 2, 3, 4},
    default = 3
})

Legacy Add Method

ยังสามารถใช้รูปแบบเดิมได้

local Dropdown = MainTab:AddDropdown("Weapon", function(value)
    print(value)
end)

Dropdown:Add("Sword")
Dropdown:Add("Gun")
Dropdown:Add("Bow")

12. Keybind

local Keybind = MainTab:AddKeybind("Toggle", function(key)
    print(key.Name)
end, {
    standard = Enum.KeyCode.F
})

Methods

Method| Description
"SetKeybind(key)"| เปลี่ยน Keybind

13. ColorPicker

local ColorPicker = MainTab:AddColorPicker(function(color)
    print(color)
end, {
    default = Color3.fromRGB(255, 0, 0)
})

ColorPicker:Set(Color3.fromRGB(0, 255, 0))

Methods

Method| Description
"Set(color)"| เปลี่ยนสี

14. Console

local Console = MainTab:AddConsole({
    y = 150,
    source = "Logs",
    readonly = true,
    full = false
})

Console:Log("System Started")
Console:Set("New Log")
print(Console:Get())

Options

Option| Description
y| ความสูง
source| Logs หรือ Lua
readonly| อ่านอย่างเดียว
full| โหมดเต็ม

Methods

Method| Description
"Set(code)"| แทนที่ข้อความ
"Get()"| อ่านข้อความ
"Log(msg)"| เพิ่ม Log

15. HorizontalAlignment

สร้างแถวสำหรับวาง Button แนวนอน

local Row = MainTab:AddHorizontalAlignment()

Row:AddButton("Left", function()
    print("Left")
end)

Row:AddButton("Right", function()
    print("Right")
end)

16. Folder

สร้างหมวดหมู่ที่สามารถพับเก็บและกางออกได้

local Folder = MainTab:AddFolder("Settings")

Folder:AddSwitch("Enabled", function(state)
    print(state)
end, false)

Folder:AddButton("Reset", function()
    print("Reset")
end)

Folder รองรับ Element Methods ทั้งหมด

---

Mobile Support

UI Engine รองรับการใช้งานบนมือถือ โดยมีเป้าหมายดังนี้

Feature| Support
Touch Input| Yes
Mouse Input| Yes
Slider Touch| Yes
Window Resize Touch| Yes
Window Toggle| Keybind

---

Complete Example

local library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/KUYKUBZ/ProjectX/refs/heads/main/Imgui/src.luau"
))()

local Window = library:AddWindow("UI Engine v2", {
    main_color = Color3.fromRGB(41, 74, 122),
    min_size = Vector2.new(400, 300),
    toggle_key = Enum.KeyCode.RightShift,
    can_resize = true
})

local Main = Window:AddTab("Main")
Main:Show()

Main:AddLabel("UI Engine v2 Example")

Main:AddButton("Click Me", function()
    print("Clicked!")
end)

Main:AddSwitch("Enabled", function(value)
    print("Enabled:", value)
end, false)

Main:AddSlider("Speed", function(value)
    print("Speed:", value)
end, {
    min = 0,
    max = 100,
    default = 50,
    step = 1
})

Main:AddDropdown("Number", function(value)
    print("Selected:", value)
end, {
    items = {1, 2, 3, 4},
    default = 1
})

Main:AddTextBox("Username", function(text)
    print(text)
end, {
    default = "Player",
    clear = false
})

Main:AddKeybind("Toggle", function(key)
    print(key.Name)
end, {
    standard = Enum.KeyCode.F
})

Main:AddColorPicker(function(color)
    print(color)
end, {
    default = Color3.fromRGB(255, 0, 0)
})

local Folder = Main:AddFolder("Advanced")

Folder:AddSwitch("Advanced Mode", function(state)
    print(state)
end)

local Console = Main:AddConsole({
    y = 150,
    source = "Logs",
    readonly = true
})

Console:Log("UI Loaded Successfully")

---
