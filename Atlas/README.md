# Atlas UI Library

A Roblox Lua UI library designed for desktop and touch devices.

> This README documents the public API found in `lib.lua.txt`. Some features depend on the execution environment (for example, filesystem and HTTP functions).

## Contents

- [Load the library](#load-the-library)
- [Create a window](#create-a-window)
- [Window options](#window-options)
- [Tabs and cards](#tabs-and-cards)
- [Elements](#elements)
- [Get, Set, and Flags](#get-set-and-flags)
- [Window methods](#window-methods)
- [Settings tab](#settings-tab)
- [Icons](#icons)
- [Config saving](#config-saving)
- [Important behavior and limitations](#important-behavior-and-limitations)

## Load the library

Load the library and call `CreateWindow`:

V1
```lua
local Atlas = loadstring(game:HttpGet("https://github.com/KUYKUBZ/ProjectX/raw/refs/heads/main/Atlas/src.lua"))()
```
V2

```lua
local Atlas = loadstring(game:HttpGet("https://github.com/KUYKUBZ/ProjectX/raw/refs/heads/main/Atlas/Atlas.lua"))()
```

## Create a window

```lua
local Window = Atlas:CreateWindow({
    Title = "Atlas Example",
    Subtitle = "My first interface",
    Icon = "Lucide:",
    Width = 665,
    Height = 380,
    Resize = false,
    Scale = 1,
    MenuKey = "RightShift",
    Notifications = true,
    KeybindList = true,
    Watermark = "Atlas Example",
    StatBar = true,
    ConfigFolder = "MyProject",
})
```

`CreateWindow` returns the Window object. Use it to create tabs and control the interface.

## Window options

| Option | Type | Default / behavior | Description |
|---|---|---|---|
| `Title` | string | `"Atlas"` | Main window title; also used as the default watermark text. |
| `Subtitle` | string | `""` | Smaller subtitle shown beside the title. |
| `Icon` | string | Built-in logo | Optional window logo icon/image identifier. |
| `Scale` | number | `1` | User scale, clamped by the library to `0.5`–`1.6`. |
| `MenuKey` | string | `"RightShift"` | Keyboard key used to show/hide the menu. |
| `Notifications` | boolean | `true` | Enables notification popups unless set to `false`. |
| `KeybindList` | boolean | `true` on desktop; initially hidden by default on touch | Shows the keybind panel. |
| `Watermark` | boolean or string | Hidden initially | `true` enables the watermark using `Title`; a string supplies the watermark text. |
| `StatBar` | boolean or table | Enabled by default | Shows the stat bar. A table controls individual stat items. |
| `ConfigFolder` | string | `"configs"` under `AtlasLib` | Changes the config subfolder. Characters outside letters, digits, `_`, and `-` are removed. |
| `Cloud` | table | Empty table | Optional cloud configuration settings. |

### StatBar table

The following keys control the visibility of individual stat bar items:

```lua
StatBar = {
    Avatar = true,
    Name = true,
    FPS = true,
    Ping = true,
    Time = true,
}
```

If a key is omitted, that item keeps its current/default visibility. The stat bar contains the local player's avatar and display name, FPS, ping, and local time.

### Cloud table

The source reads these optional values:

```lua
Cloud = {
    BaseUrl = "https://your-service.example",
    Script = "MyScript",
}
```

Cloud-related UI/actions require a compatible service and an available HTTP request function in the environment. Leaving `BaseUrl` empty does not configure a working cloud service.

## Tabs and cards

### AddTab

```lua
local MainTab = Window:AddTab({
    Name = "Main",
    Icon = "dashboard",
})
```

| Option | Type | Default | Description |
|---|---|---|---|
| `Name` | string | `"Tab"` | Tab label. |
| `Icon` | string | `"dashboard"` | Tab icon identifier. |

`AddTab` returns a Tab object.

### Tab:Select()

Selects that tab:

```lua
MainTab:Select()
```

### AddCard

```lua
local MainCard = MainTab:AddCard({
    Title = "Main Controls",
    Icon = "settings",
    Side = "Left",
})
```

| Option | Type | Default | Description |
|---|---|---|---|
| `Title` | string | `"Card"` | Card heading. |
| `Icon` | string | `"dashboard"` | Card icon. |
| `Side` | string | Automatic | `"Left"` or `"Right"`. If omitted, the library chooses the less-populated column. |

## Elements

All element option tables support these common fields where the element is flag-enabled:

| Option | Type | Description |
|---|---|---|
| `Name` | string | Element label. |
| `Description` | string | Smaller description below the label. |
| `Flag` | string | Stable key used to access the element through `Window.Flags` and to identify it in configs. |
| `Save` | boolean | Set to `false` to exclude the element from saved local configs. |
| `Callback` | function | Called when the element value changes (or when a button is pressed). |

Use unique `Flag` values. `Get()` and `Set()` are attached to returned value elements when a `Flag` is supplied.

### AddToggle

```lua
local Enabled = MainCard:AddToggle({
    Name = "Enabled",
    Description = "Turn the feature on or off",
    Default = false,
    Flag = "enabled",
    Callback = function(value)
        print("Enabled:", value)
    end,
})
```

| Option | Type | Default |
|---|---|---|
| `Default` | boolean | `false` unless supplied |
| `Badge` | string | None |

Callback receives a boolean.

### AddCheckbox

```lua
local Checked = MainCard:AddCheckbox({
    Name = "Checkbox",
    Description = "Example checkbox",
    Default = true,
    Flag = "checkbox",
    Callback = function(value)
        print("Checked:", value)
    end,
})
```

| Option | Type | Default |
|---|---|---|
| `Default` | boolean | `false` unless supplied |
| `Badge` | string | None |

Callback receives a boolean.

### AddSlider

```lua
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
```

| Option | Type | Default |
|---|---|---|
| `Min` | number | `0` |
| `Max` | number | `100` |
| `Default` | number | `Min` |
| `Increment` | number | `1` |

Callback receives a number. Values are snapped to the configured increment and clamped to the slider range.

### AddDropdown

```lua
local Difficulty = MainCard:AddDropdown({
    Name = "Difficulty",
    Description = "Choose a difficulty",
    Options = {"Easy", "Normal", "Hard"},
    Multi = false,
    Default = "Normal",
    Flag = "difficulty",
    Callback = function(value)
        print("Selected:", value)
    end,
})
```

| Option | Type | Default |
|---|---|---|
| `Options` | table of strings | Required |
| `Multi` | boolean | `false` |
| `Default` | string or table | No selection unless supplied |

- Single-select dropdown callbacks/`Get()` return the selected string (or `nil` when nothing is selected).
- Multi-select dropdown callbacks/`Get()` return an array of selected strings.
- `SetOptions(newOptions)` replaces the available options and drops selections that are no longer present.
- `Set({})` clears the selection when the element has a `Flag`.

### AddColorPicker

```lua
local Accent = MainCard:AddColorPicker({
    Name = "Accent Color",
    Description = "Choose a color",
    Default = Color3.fromRGB(69, 149, 230),
    Flag = "accent",
    Callback = function(color)
        print(color)
    end,
})
```

`Default` is a `Color3`. Callback and `Get()` return a `Color3`. `Set()` accepts either a `Color3` or a hex string such as `"#4595e6"`.

### AddInput

```lua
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
```

| Option | Type | Default |
|---|---|---|
| `Placeholder` | string | `""` |
| `Default` | string | `""` |

The value is a string. The change callback is triggered when the text box loses focus.

### AddKeybind

```lua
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
```

- `Default`: initial key name; defaults to `"None"`.
- `Changed`: callback for key changes. In this implementation it is passed through the common `Callback` slot.
- `Callback`: called when the bound action is pressed.
- On touch devices, a non-menu keybind can create a movable floating action button.

### AddButton

```lua
MainCard:AddButton({
    Name = "Run",
    Description = "Run the example callback",
    Text = "Execute",
    Badge = "BETA",
    Callback = function()
        print("Button pressed")
    end,
})
```

| Option | Type | Default |
|---|---|---|
| `Name` | string | `"Button"` |
| `Description` | string | `""` |
| `Text` | string | `"Run"` |
| `Badge` | string | None |
| `Callback` | function | None |

`AddButton` does not return a flag-enabled value element.

### AddSeparator

Adds a separator line, optionally with text:

```lua
MainCard:AddSeparator("Advanced")
```

## Get, Set, and Flags

`Get()` and `Set(value)` are added to elements that are created with a `Flag`.

```lua
local Toggle = MainCard:AddToggle({
    Name = "Auto Mode",
    Default = false,
    Flag = "auto_mode",
})

print(Toggle:Get()) -- false

Toggle:Set(true)
print(Toggle:Get()) -- true
```

You can also access the same element through `Window.Flags`:

```lua
Window.Flags.auto_mode:Set(true)
print(Window.Flags.auto_mode:Get())
```

### Get/Set value types

| Element | `Get()` returns | `Set(value)` accepts |
|---|---|---|
| Toggle | boolean | boolean |
| Checkbox | boolean | boolean |
| Slider | number | number |
| Dropdown (single) | string or `nil` | string or table |
| Dropdown (multi) | table of strings | table of strings |
| ColorPicker | `Color3` | `Color3` or hex string |
| Input | string | string |
| Keybind | key-name string | key-name string |

Examples:

```lua
Toggle:Set(false)
Volume:Set(75)
Difficulty:Set("Hard")
Difficulty:Set({"Hard"}) -- table form is also accepted
Accent:Set(Color3.fromRGB(255, 80, 80))
Accent:Set("#ff5050")
PlayerName:Set("Alex")
ActionKey:Set("G")
```

### Clear and reset a dropdown

There is no built-in `ResetDropdown()` method in this library. Clear a dropdown selection with:

```lua
Difficulty:Set({})
```

Set it back to a particular choice with:

```lua
Difficulty:Set("Normal")
```

For a multi-select dropdown, pass a table:

```lua
Difficulty:Set({"Easy", "Hard"})
```

Update the available choices with:

```lua
Difficulty:SetOptions({"Easy", "Normal", "Hard", "Extreme"})
```

`SetOptions()` changes the option list; it is not the same as clearing or resetting the selected value.

### Important Get/Set notes

- A returned element only receives `Get()` and `Set()` if it has a registered value and a `Flag` was supplied.
- Use the returned element variable or `Window.Flags[flagName]`.
- `Set()` updates the UI and runs the change callback when the value actually changes.
- For color pickers, `Get()` returns a `Color3`; a hex string is accepted by `Set()`.
- For a single-select dropdown, `Get()` returns one string, while multi-select returns a table.
- The library does not expose a public `ResetDropdown()` method.

## Window methods

| Method | Description |
|---|---|
| `Window:AddTab(options)` | Creates and returns a tab. |
| `Window:Notify(options)` | Displays a notification. |
| `Window:SetVisible(boolean)` | Shows or hides the window. |
| `Window:Toggle()` | Toggles window visibility. |
| `Window:SaveConfig(name)` | Saves the current flag values locally. |
| `Window:LoadConfig(name)` | Loads flag values from a local config. |
| `Window:SetNotifications(boolean)` | Enables/disables notifications. |
| `Window:SetStatBar(booleanOrTable)` | Shows/hides the stat bar; a table can set individual stat item visibility. |
| `Window:SetWatermark(boolean)` | Shows/hides the watermark. |
| `Window:SetKeybindList(boolean)` | Shows/hides the keybind list. |
| `Window:OnUnload(callback)` | Registers a function to run when the UI unloads. |
| `Window:Unload()` | Unloads and cleans up the UI. |
| `Window:AddSettingsTab(options)` | Adds a ready-made settings/config tab. |

### Notify

```lua
Window:Notify({
    Title = "Atlas",
    Text = "Settings applied",
    Type = "success",
})
```

Supported `Type` values: `"success"`, `"ok"`, `"off"`, `"error"`, and `"info"`. Unknown values fall back to `"info"`.

### Visibility

```lua
Window:SetVisible(false) -- hide
Window:SetVisible(true)  -- show
Window:Toggle()          -- switch current visibility
```

### Stat bar

```lua
Window:SetStatBar({
    Avatar = true,
    Name = true,
    FPS = true,
    Ping = false,
    Time = true,
})
```

### Unload callback

```lua
Window:OnUnload(function()
    print("Atlas UI unloaded")
end)

-- Later:
Window:Unload()
```

## Settings tab

Create the built-in settings tab with:

```lua
Window:AddSettingsTab({
    Name = "Settings",
    Icon = "tune",
})
```

It creates:
- A Menu card with the menu keybind and toggles for notifications, keybind list, watermark, and stat bar.
- A Configs card with an input for the config name and Save, Load, and Unload buttons.

## Icons

The source supports:
- Built-in icon names, such as `"dashboard"`, `"settings"`, `"save"`, and `"tune"`.
- Roblox asset IDs in the form `"rbxassetid://123456789"`.
- Nebula icon identifiers in the form `"Pack:name"`, for example `"Lucide:house"`, `"Phosphor:hand"`, or `"Material:view_in_ar"`.

The icon name must be supported by the library's icon resolver or the external icon source.

## Config saving

Local configs store registered flag values in JSON files under:

```text
AtlasLib/<ConfigFolder>/<config-name>.json
```

- The default folder is `AtlasLib/configs`.
- `Save = false` excludes an element from local config snapshots.
- Config names are sanitized and limited to 40 characters.
- Config persistence depends on filesystem functions such as `writefile`, `readfile`, `isfile`, `makefolder`, `isfolder`, `listfiles`, and `delfile`. If those functions are unavailable, behavior may be limited to in-memory storage for the current session.
- `SaveConfig` and `LoadConfig` use the window's registered flags.

## Important behavior and limitations

- The UI is designed to work with mouse and touch input; some keybind behavior differs on touch devices.
- `Get()`/`Set()` require a flagged, registered value element.
- `AddButton` and `AddSeparator` do not return `Get()`/`Set()` controls.
- Dropdown options must contain the selected value for it to be selected. `SetOptions()` removes selected entries that are no longer available.
- The source does not define `ResetDropdown()`.
- HTTP/cloud functionality requires a compatible endpoint and request support in the runtime.
- Only use scripts and UI code in experiences and environments where you have permission to do so.

## License

No license declaration was found in the supplied source file. Add a license only if you own the project or have permission to choose one.
