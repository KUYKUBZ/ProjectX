# UI Engine v2 (v1.3a) Documentation

ไลบรารีสำหรับสร้าง GUI บน Roblox (สร้างโดย Singularity และปรับแต่งเพิ่มเติมให้รองรับการใส่ Element ลงบน Window โดยตรงได้โดยไม่ต้องสร้าง Tab ก่อน)

---

## 🚀 การเริ่มต้นใช้งาน (Setup)

```lua
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/KUYKUBZ/ProjectX/refs/heads/main/Imgui/src.luau"))()

-- สร้างหน้าต่างหลัก
local Window = library:AddWindow("My Script", {
    main_color = Color3.fromRGB(41, 74, 122), -- สีหลักของ UI
    min_size = Vector2.new(400, 300),        -- ขนาดเริ่มต้นและขนาดต่ำสุด
    toggle_key = Enum.KeyCode.RightShift,     -- ปุ่มเปิด/ปิด UI
    can_resize = true                         -- อนุญาตให้ลากขยายหน้าต่างได้
})
```

---

## 📚 สารบัญเมธอด (API Reference)

### 1. Library Methods
เมธอดหลักของตัวไลบรารี

| เมธอด (Method) | พารามิเตอร์ (Parameters) | ค่าที่ส่งกลับ (Returns) | คำอธิบาย |
| :--- | :--- | :--- | :--- |
| `library:AddWindow(title, options)` | `title` (string)<br>`options` (table - optional) | `window_data` (table)<br>`Window` (Instance) | สร้างหน้าต่าง UI ใหม่ หากไม่ใส่ `options` จะใช้ค่าเริ่มต้น (`ui_options`) |
| `library:FormatWindows()` | ไม่มี | ไม่มี | จัดเรียงตำแหน่งหน้าต่างทั้งหมดที่มีอยู่ให้อยู่ในแนวเดียวกันอัตโนมัติ |

---

### 2. Window Methods
เมธอดสำหรับจัดการหน้าต่าง (หมายเหตุ: เมธอดของ Tab ทั้งหมดสามารถเรียกใช้ผ่าน `Window` ได้โดยตรงเช่นกัน หากไม่ได้สร้าง Tab แยก)

| เมธอด (Method) | พารามิเตอร์ (Parameters) | ค่าที่ส่งกลับ (Returns) | คำอธิบาย |
| :--- | :--- | :--- | :--- |
| `Window:AddTab(tab_name)` | `tab_name` (string) | `tab_data` (table)<br>`new_tab` (Instance) | สร้างแท็บใหม่ด้านบนของหน้าต่าง |

---

### 3. Tab & Element Methods
เมธอดสำหรับสร้าง UI Elements ต่างๆ (เรียกใช้ได้ทั้งบน `Tab`, `Window`, และ `Folder`)

#### 🔹 `tab:Show()`
แสดงแท็บนี้และซ่อนแท็บอื่น
```lua
local MainTab = Window:AddTab("Main")
MainTab:Show() -- บังคับเปิดหน้าแท็บนี้ทันที
```

#### 🔹 `tab:AddLabel(label_text)`
สร้างข้อความ (รองรับการขึ้นบรรทัดใหม่ `\n` และปรับความสูงอัตโนมัติ)
* **Returns:** `label_data` (table), `label` (TextLabel)
* **Sub-methods:**
  * `label_data:Set(new_text)` — เปลี่ยนข้อความ
  * `label_data:Get()` — ดึงข้อความปัจจุบัน
  * `label_data:SetColor(color)` — เปลี่ยนสีข้อความ (`Color3`)
  * `label_data:SetVisible(bool)` — ซ่อนหรือแสดงข้อความ (`true` / `false`)

```lua
local InfoLabel = MainTab:AddLabel("สถานะ: กำลังรอ...")
InfoLabel:Set("สถานะ: พร้อมใช้งาน\nบรรทัดที่ 2")
InfoLabel:SetColor(Color3.fromRGB(0, 255, 0))
```

#### 🔹 `tab:AddButton(button_text, callback)`
สร้างปุ่มกดพร้อมเอฟเฟกต์ Ripple
* **Returns:** `button` (TextButton)

```lua
MainTab:AddButton("Click Me", function()
    print("กดปุ่มแล้ว!")
end)
```

#### 🔹 `tab:AddSwitch(switch_text, callback)`
สร้างสวิตช์เปิด/ปิด (Checkbox)
* **Returns:** `switch_data` (table), `switch` (TextButton)
* **Sub-methods:**
  * `switch_data:Set(bool)` — กำหนดสถานะเปิด/ปิด (`true` / `false`) และเรียก `callback` ทันที

```lua
local AutoFarm = MainTab:AddSwitch("Auto Farm", function(state)
    print("สถานะ Auto Farm:", state)
end)
AutoFarm:Set(true) -- สั่งเปิดอัตโนมัติ
```

#### 🔹 `tab:AddTextBox(textbox_text, callback, textbox_options)`
สร้างช่องกรอกข้อความ (ทำงานเมื่อกด Enter / FocusLost)
* **Options:** `{ clear = true }` (ล้างข้อความหลังกด Enter หรือไม่ ค่าเริ่มต้นคือ `true`)
* **Returns:** `textbox` (TextBox)

```lua
MainTab:AddTextBox("ใส่ชื่อผู้เล่น...", function(text)
    print("ข้อความที่พิมพ์:", text)
end, { clear = false })
```

#### 🔹 `tab:AddSlider(slider_text, callback, slider_options)`
สร้างแถบเลื่อนปรับค่าตัวเลข
* **Options:** `{ min = 0, max = 100, readonly = false }`
* **Returns:** `slider_data` (table), `slider` (ImageLabel)
* **Sub-methods:**
  * `slider_data:Set(new_value)` — ตั้งค่าตำแหน่ง Slider (รับค่า `0 - 100` คิดเป็นเปอร์เซ็นต์ของแถบ)

```lua
local SpeedSlider = MainTab:AddSlider("WalkSpeed", function(val)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = val
end, { min = 16, max = 200, readonly = false })

SpeedSlider:Set(50) -- ตั้งค่าแถบไว้ที่ 50%
```

#### 🔹 `tab:AddKeybind(keybind_name, callback, keybind_options)`
สร้างปุ่มตั้งค่าคีย์ลัด
* **Options:** `{ standard = Enum.KeyCode.RightShift }` (ปุ่มเริ่มต้น)
* **Returns:** `keybind_data` (table), `keybind` (Enum.KeyCode)
* **Sub-methods:**
  * `keybind_data:SetKeybind(KeyCode)` — เปลี่ยนปุ่มคีย์ลัดผ่านโค้ด

```lua
local MyBind = MainTab:AddKeybind("Fly Toggle", function(key)
    print("กดคีย์ลัด:", key.Name)
end, { standard = Enum.KeyCode.F })
```

#### 🔹 `tab:AddDropdown(dropdown_name, callback)`
สร้างเมนูตัวเลือกแบบเลื่อนลง
* **Returns:** `dropdown_data` (table), `dropdown` (TextButton)
* **Sub-methods:**
  * `dropdown_data:Add(name)` — เพิ่มตัวเลือกใหม่ ส่งกลับ `object` (TextButton) และ `object_data` (ซึ่งมีเมธอด `:Remove()` สำหรับลบตัวเลือกนั้น)

```lua
local WeaponDrop = MainTab:AddDropdown("เลือกอาวุธ", function(selected)
    print("เลือก:", selected)
end)

local obj1, obj1_data = WeaponDrop:Add("Sword")
local obj2, obj2_data = WeaponDrop:Add("Gun")
-- obj2_data:Remove() -- ใช้สำหรับลบตัวเลือกออก
```

#### 🔹 `tab:AddColorPicker(callback)`
สร้างตารางเลือกสี (Palette + Saturation)
* **Returns:** `color_picker_data` (table), `color_picker` (ImageLabel)
* **Sub-methods:**
  * `color_picker_data:Set(color)` — กำหนดสีเริ่มต้น (`Color3`)

```lua
local ESPColor = MainTab:AddColorPicker(function(color)
    print("สีที่เลือก:", color)
end)
ESPColor:Set(Color3.fromRGB(255, 0, 0))
```

#### 🔹 `tab:AddConsole(console_options)`
สร้างกล่องแสดงข้อความขนาดใหญ่ / ตัวแก้ไขโค้ด
* **Options:** `{ y = 200, source = "Logs", readonly = true, full = false }`
  * `source`: `"Logs"` (ซ่อนเลขบรรทัด, เน้นข้อความใน `[...]`) หรือ `"Lua"` (แสดงเลขบรรทัด)
* **Returns:** `console_data` (table), `console` (ImageLabel)
* **Sub-methods:**
  * `console_data:Set(code)` — แทนที่ข้อความทั้งหมดใน Console
  * `console_data:Get()` — ดึงข้อความทั้งหมดใน Console
  * `console_data:Log(msg)` — เพิ่มข้อความต่อท้ายในรูปแบบ `[*] msg` พร้อมขึ้นบรรทัดใหม่

```lua
local Console = MainTab:AddConsole({
    y = 150,
    source = "Logs",
    readonly = true
})
Console:Log("เริ่มต้นระบบสำเร็จ")
```

#### 🔹 `tab:AddHorizontalAlignment()`
สร้างแถวแนวนอนสำหรับจัดวางปุ่มให้อยู่บรรทัดเดียวกัน
* **Returns:** `ha_data` (table), `ha` (Frame)
* **Sub-methods:**
  * `ha_data:AddButton(button_text, callback)` — เพิ่มปุ่มเรียงต่อกันในแนวนอน

```lua
local Row = MainTab:AddHorizontalAlignment()
Row:AddButton("ปุ่มซ้าย", function() print("Left") end)
Row:AddButton("ปุ่มขวา", function() print("Right") end)
```

#### 🔹 `tab:AddFolder(folder_name)`
สร้างหมวดหมู่ที่สามารถพับเก็บ/กางออกได้ (Collapsible Folder)
* **Returns:** `folder_data` (table), `folder` (ImageLabel)
* **Sub-methods:** รองรับเมธอดการสร้าง Element ทั้งหมดเหมือน `Tab` (เช่น `folder:AddButton()`, `folder:AddSwitch()`, `folder:AddSlider()` ฯลฯ)

```lua
local PlayerFolder = MainTab:AddFolder("ตั้งค่าผู้เล่น")
PlayerFolder:AddSwitch("Infinite Jump", function(state)
    -- โค้ด
end)
PlayerFolder:AddButton("Reset Character", function()
    game.Players.LocalPlayer.Character:BreakJoints()
end)
```
