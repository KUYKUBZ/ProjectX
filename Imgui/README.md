# imgui.luau

A lightweight Roblox Lua UI library with draggable/resizable windows, tabs, folders, and common UI elements.

> Source: `imgui.luau`  
> Version: **1.3a**  
> Original author: **Singularity**

## Features

- Create multiple UI windows.
- Add tabs and switch between tabs.
- Add elements directly to a tab.
- Organize elements inside collapsible folders.
- Add buttons, switches, text boxes, sliders, keybinds, dropdowns, and color pickers.
- Add a Lua/Log console with `Set`, `Get`, and `Log` methods.
- Add horizontal button alignment.
- Supports mouse and touch input for window resizing and slider interaction.
- Customize the main color and minimum window size.

## Installation

Place `imgui.luau` somewhere accessible to your script, then load it using the method supported by your environment.

Example using `loadstring`:

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/KUYKUBZ/ProjectX/refs/heads/main/Imgui/ImGui.luau"))()
```

Replace `RAW_URL_HERE` with the raw URL of your hosted `imgui.luau` file.

## Quick start

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/KUYKUBZ/ProjectX/refs/heads/main/Imgui/ImGui.luau"))()

local Window = Library:AddWindow("Example Window", {
    main_color = Color3.fromRGB(0, 0, 0),
    min_size = Vector2.new(380, 200),
    toggle_key = Enum.KeyCode.RightShift,
    can_resize = true,
})

local MainTab = Window:AddTab("Main")

MainTab:AddLabel("Welcome to imgui.luau")

MainTab:AddButton("Click me", function()
    print("Button clicked")
end)

local Enabled = MainTab:AddSwitch("Enabled", function(value)
    print("Enabled:", value)
end, false)

local Amount = MainTab:AddSlider("Amount", function(value)
    print("Amount:", value)
end, {
    min = 0,
    max = 100,
    default = 25,
    step = 1,
})

local Input = MainTab:AddTextBox("Enter text", function(text)
    print("Input:", text)
end, {
    default = "",
    clear = false,
})
```

## Window API

### `Library:AddWindow(title, options)`

Creates a window and returns:

```lua
local WindowData, WindowObject = Library:AddWindow("My Window", options)
```

| Option | Type | Default | Description |
|---|---|---|---|
| `main_color` | `Color3` | `Color3.fromRGB(0, 0, 0)` | Main accent color |
| `min_size` | `Vector2` | `Vector2.new(400, 300)` | Minimum/initial window size |
| `toggle_key` | `Enum.KeyCode` | `Enum.KeyCode.RightShift` | Default key option in the library configuration |
| `can_resize` | `boolean` | `true` | Allows resizing the window |

The library sets `tween_time` internally to `0.1`.

### `Library:FormatWindows()`

Reformats the positions of the current windows.

```lua
Library:FormatWindows()
```

## Tabs

### `Window:AddTab(tabName)`

Creates a tab and returns its API table and UI object.

```lua
local Tab = Window:AddTab("Combat")
```

### `Tab:Show()`

Selects and displays the tab.

```lua
Tab:Show()
```

## Elements

### Label

```lua
local LabelData, LabelObject = Tab:AddLabel("Status: Ready\nHealth: 100")

LabelData:Set("Status: Running")
print(LabelData:Get())

LabelData:SetColor(Color3.fromRGB(0, 255, 0))
LabelData:SetVisible(false)
LabelData:SetVisible(true)
```

| Method | Description |
|---|---|
| `Set(text)` | Changes the label text |
| `Get()` | Returns the current text |
| `SetColor(color)` | Changes the text color when `color` is a `Color3` |
| `SetVisible(boolean)` | Shows or hides the label |

The label data also exposes `LabelData.Object`.

### Button

```lua
Tab:AddButton("Print message", function()
    print("Hello!")
end)
```

Runs the callback when clicked. The callback does not receive arguments.

### Switch

```lua
local SwitchData = Tab:AddSwitch("Auto Mode", function(enabled)
    print("Auto Mode:", enabled)
end, false)

print(SwitchData:Get())
SwitchData:Set(true)
SwitchData:Set(false)
```

| Argument / Method | Description |
|---|---|
| `default_value` | Optional initial boolean value |
| `Get()` | Returns the current boolean state |
| `Set(boolean)` | Updates the state and invokes the callback |

### TextBox

```lua
local TextBoxData = Tab:AddTextBox("Enter username", function(text)
    print("Submitted:", text)
end, {
    default = "Player",
    clear = false,
})

print(TextBoxData:Get())
TextBoxData:Set("New value")
```

Options:

| Option | Type | Default | Description |
|---|---|---|---|
| `default` | `string` | `""` | Initial text |
| `clear` | `boolean` | `false` | Clears the text after a non-empty submission |

The callback runs when the text box loses focus through the submit action and contains non-empty text.

Methods: `Get()` returns the current text; `Set(text)` changes it. The data table also exposes `TextBoxData.Object`.

### Slider

```lua
local SliderData = Tab:AddSlider("WalkSpeed", function(value)
    print("WalkSpeed:", value)
end, {
    min = 0,
    max = 100,
    default = 16,
    step = 1,
})

print(SliderData:Get())
SliderData:Set(30)
```

Options:

| Option | Type | Default | Description |
|---|---|---|---|
| `min` | `number` | `0` | Minimum value |
| `max` | `number` | `100` | Maximum value |
| `default` | `number` | `min` | Initial value |
| `step` | `number` | `1` | Value increment; treated as an absolute step |
| `readonly` | `boolean` | `false` | Read-only option |

Methods: `Get()` returns the current value; `Set(number)` changes the value and invokes the callback.

### Keybind

```lua
local KeybindData = Tab:AddKeybind("Toggle UI", function(key)
    print("Keybind pressed:", key)
end, {
    standard = Enum.KeyCode.RightShift,
})

print(KeybindData:GetKeybind())
KeybindData:SetKeybind(Enum.KeyCode.F)
```

Options:

| Option | Type | Default |
|---|---|---|
| `standard` | `Enum.KeyCode` | `Enum.KeyCode.RightShift` |

Methods:
- `SetKeybind(enumItem)` changes the assigned key when passed an `EnumItem`.
- `GetKeybind()` returns the current key.

### Dropdown

The dropdown accepts either an array of items or an options table.

```lua
local DropdownData = Tab:AddDropdown("Select Mode", function(value)
    print("Selected:", value)
end, {
    items = {"Normal", "Fast", "Slow"},
    default = "Normal",
})

print(DropdownData:Get())
DropdownData:Set("Fast")
DropdownData:Add("Extreme")
```

Array form:

```lua
local DropdownData = Tab:AddDropdown("Select Mode", function(value)
    print(value)
end, {"Normal", "Fast", "Slow"})
```

Options table:

| Option | Description |
|---|---|
| `items` | Array of dropdown items |
| `values` | Alternative array field |
| `default` | Default selected item |

Methods:
- `Add(item)` adds an item to the dropdown.
- `Get()` returns the selected item.
- `Set(item)` selects an item and invokes the callback.

The implementation also provides a `Remove()` method on the dropdown item object returned internally by its item creation logic.

### ColorPicker

```lua
local ColorPickerData = Tab:AddColorPicker(function(color)
    print("Selected color:", color)
end, {
    default = Color3.fromRGB(255, 0, 0),
})

print(ColorPickerData:Get())
ColorPickerData:Set(Color3.fromRGB(0, 170, 255))
```

Options:

| Option | Type | Default | Description |
|---|---|---|---|
| `default` | `Color3` | `Color3.new(1, 1, 1)` | Initial color |

Methods: `Get()` returns the current `Color3`; `Set(color)` updates the color and invokes the callback.

### Console

```lua
local ConsoleData, ConsoleObject = Tab:AddConsole({
    y = 200,
    source = "Logs",
    readonly = true,
    full = false,
})

ConsoleData:Log("Library loaded")
ConsoleData:Set("New console content")
print(ConsoleData:Get())
```

Options:

| Option | Type | Default | Description |
|---|---|---|---|
| `y` | `number` | `200` | Console height |
| `source` | `string` | `"Logs"` | `"Logs"` or `"Lua"` display mode |
| `readonly` | `boolean` | `false` | Prevents editing the console text |
| `full` | `boolean` | `false` | Uses the available tab height |

Methods:
- `Set(text)` replaces the console contents.
- `Get()` returns the console contents.
- `Log(message)` appends a message and a newline.

## Layout helpers

### Folder

Creates a collapsible folder inside a tab.

```lua
local Folder = Tab:AddFolder("Settings")

Folder:AddSwitch("Enabled", function(value)
    print(value)
end, false)

Folder:AddButton("Reset", function()
    print("Reset")
end)

Folder:AddLabel("Options")
```

The folder exposes the same element-creation methods as a tab, allowing supported elements to be placed inside it. The folder opens and closes when its header is clicked.

### Horizontal alignment

Creates a horizontal container. The current implementation exposes `AddButton` on the returned container API.

```lua
local Horizontal = Tab:AddHorizontalAlignment()

Horizontal:AddButton("One", function()
    print("One")
end)

Horizontal:AddButton("Two", function()
    print("Two")
end)
```

## Complete example

```lua
local Library = loadstring(game:HttpGet("RAW_URL_HERE"))()

local Window = Library:AddWindow("My UI", {
    main_color = Color3.fromRGB(40, 140, 220),
    min_size = Vector2.new(420, 320),
    can_resize = true,
})

local Main = Window:AddTab("Main")
local Settings = Window:AddTab("Settings")

Main:AddLabel("Example interface")

Main:AddButton("Notify", function()
    print("Hello from imgui.luau")
end)

local Toggle = Main:AddSwitch("Feature", function(state)
    print("Feature:", state)
end, true)

local Slider = Main:AddSlider("Power", function(value)
    print("Power:", value)
end, {
    min = 1,
    max = 50,
    default = 10,
    step = 1,
})

local Dropdown = Main:AddDropdown("Mode", function(value)
    print("Mode:", value)
end, {
    items = {"Easy", "Normal", "Hard"},
    default = "Normal",
})

local Folder = Settings:AddFolder("Extra")
Folder:AddSwitch("Extra feature", function(state)
    print("Extra:", state)
end, false)

local Console = Settings:AddConsole({
    source = "Logs",
    readonly = true,
    y = 180,
})

Console:Log("UI initialized")
```

## Notes

- This README documents the API visible in the supplied `imgui.luau` source.
- Callbacks are protected with `pcall` in the element implementations where applicable.
- `Set()` methods for switches, sliders, dropdowns, and color pickers invoke their callbacks.
- A switch invokes its callback once during creation with its initial state.
- A dropdown's initial callback behavior depends on its initialization path; use `Set()` when you want to explicitly select a value and fire the callback.
- The library parents its ScreenGui to `CoreGui`; execution environments differ in whether this is permitted.
- This library is intended for UI creation. Use it in projects and environments where you have permission to run the code.
