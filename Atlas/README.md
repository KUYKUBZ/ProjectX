# Atlas UI Library

A customizable Roblox UI library designed for desktop and mobile
interfaces.

## Table of Contents

-   [Installation](#installation)
-   [Create a Window](#create-a-window)
-   [Window Options](#window-options)
-   [Create Tabs and Cards](#create-tabs-and-cards)
-   [UI Elements](#ui-elements)
    -   [Toggle](#toggle)
    -   [Checkbox](#checkbox)
    -   [Slider](#slider)
    -   [Dropdown](#dropdown)
    -   [Color Picker](#color-picker)
    -   [Input](#input)
    -   [Keybind](#keybind)
    -   [Button](#button)
    -   [Separator](#separator)
-   [Window Methods](#window-methods)
-   [Settings Tab](#settings-tab)
-   [Icons](#icons)
-   [Notes](#notes)

## Installation

Load the library from your hosted source:

``` lua
local Atlas = loadstring(game:HttpGet("[YOUR_LIBRARY_URL](https://github.com/KUYKUBZ/ProjectX/raw/refs/heads/main/Atlas/src.lua)"))()
```

## Create a Window

``` lua
local Atlas = loadstring(game:HttpGet("https://github.com/KUYKUBZ/ProjectX/raw/refs/heads/main/Atlas/src.lua"))()

local Window = Atlas:CreateWindow({
    Title = "My Hub",
    Icon = true,
    Watermark = "My Hub",
    KeybindList = true,
    StatBar = true,
    Scale = 1,
    ConfigFolder = "MyHub"
})
```

## Window Options

  -----------------------------------------------------------------------
  Option                  Type                    Description
  ----------------------- ----------------------- -----------------------
  `Title`                 string                  Title used by the
                                                  window and default
                                                  watermark text.

  `Icon`                  boolean                 Enables the library
                                                  logo in the watermark.

  `Watermark`             boolean/string          Controls the watermark.
                                                  A string sets its
                                                  displayed text.

  `KeybindList`           boolean                 Shows or hides the
                                                  keybind list.

  `StatBar`               boolean/table           Shows or hides the
                                                  status bar, or
                                                  configures its items.

  `Scale`                 number                  UI scale. Values are
                                                  clamped between `0.5`
                                                  and `1.6`.

  `ConfigFolder`          string                  Custom folder name used
                                                  for configuration
                                                  files.
  -----------------------------------------------------------------------

### StatBar Options

`StatBar` also accepts a table. Each listed property controls the
visibility of that item:

``` lua
StatBar = {
    Avatar = true,
    Name = true,
    FPS = true,
    Ping = true,
    Time = true
}
```

If an item is omitted, its default visibility is retained.

## Create Tabs and Cards

``` lua
local MainTab = Window:AddTab({
    Name = "Main",
    Icon = "dashboard"
})

local MainCard = MainTab:AddCard({
    Title = "Player Settings",
    Icon = "user",
    Side = "Left"
})
```

### Tab Options

  Option   Type     Description
  -------- -------- -------------
  `Name`   string   Tab name.
  `Icon`   string   Tab icon.

### Card Options

  -----------------------------------------------------------------------
  Option                  Type                    Description
  ----------------------- ----------------------- -----------------------
  `Title`                 string                  Card title.

  `Icon`                  string                  Card icon.

  `Side`                  string                  Card column: `"Left"`
                                                  or `"Right"`. If
                                                  omitted, the library
                                                  chooses a column
                                                  automatically.
  -----------------------------------------------------------------------

## UI Elements

The examples below use `MainCard` created in the previous section.

### Toggle

``` lua
MainCard:AddToggle({
    Name = "Example Toggle",
    Description = "Enable or disable a feature",
    Default = false,
    Flag = "ExampleToggle",
    Badge = "NEW",
    Callback = function(Value)
        print("Toggle:", Value)
    end
})
```

  -----------------------------------------------------------------------
  Option                  Type                    Description
  ----------------------- ----------------------- -----------------------
  `Name`                  string                  Element name.

  `Description`           string                  Description shown under
                                                  the name.

  `Default`               boolean                 Initial state.

  `Flag`                  string                  Unique identifier used
                                                  for values and
                                                  configuration saving.

  `Badge`                 string                  Optional badge text.

  `Callback`              function                Called when the value
                                                  changes.
  -----------------------------------------------------------------------

### Checkbox

``` lua
MainCard:AddCheckbox({
    Name = "Example Checkbox",
    Description = "Checkbox description",
    Default = false,
    Flag = "ExampleCheckbox",
    Badge = "OPTIONAL",
    Callback = function(Value)
        print("Checkbox:", Value)
    end
})
```

The checkbox supports the same options as Toggle.

### Slider

``` lua
MainCard:AddSlider({
    Name = "Walk Speed",
    Description = "Adjust the value",
    Min = 0,
    Max = 100,
    Default = 16,
    Increment = 1,
    Flag = "WalkSpeed",
    Callback = function(Value)
        print("Slider:", Value)
    end
})
```

  Option          Type       Description
  --------------- ---------- -----------------------------------------
  `Name`          string     Element name.
  `Description`   string     Description.
  `Min`           number     Minimum value; defaults to `0`.
  `Max`           number     Maximum value; defaults to `100`.
  `Default`       number     Initial value; defaults to the minimum.
  `Increment`     number     Value step; defaults to `1`.
  `Flag`          string     Unique identifier.
  `Callback`      function   Called when the value changes.

### Dropdown

``` lua
local Dropdown = MainCard:AddDropdown({
    Name = "Select an Option",
    Description = "Choose an item",
    Options = {"Option 1", "Option 2", "Option 3"},
    Multi = false,
    Default = "Option 1",
    Flag = "ExampleDropdown",
    Callback = function(Value)
        print("Selected:", Value)
    end
})
```

  Option          Type       Description
  --------------- ---------- ------------------------------------------
  `Name`          string     Element name.
  `Description`   string     Description.
  `Options`       table      Available choices.
  `Multi`         boolean    Allows multiple selections when enabled.
  `Default`       any        Initial selection.
  `Flag`          string     Unique identifier.
  `Callback`      function   Called when the selection changes.

Update dropdown choices later:

``` lua
Dropdown:SetOptions({
    "New Option 1",
    "New Option 2"
})
```

### Color Picker

``` lua
MainCard:AddColorPicker({
    Name = "Theme Color",
    Description = "Choose a color",
    Default = Color3.fromRGB(0, 170, 255),
    Flag = "ThemeColor",
    Callback = function(Value)
        print("Color:", Value)
    end
})
```

  Option          Type            Description
  --------------- --------------- --------------------------------
  `Name`          string          Element name.
  `Description`   string          Description.
  `Default`       Color3/string   Initial color value.
  `Flag`          string          Unique identifier.
  `Callback`      function        Called when the color changes.

### Input

``` lua
MainCard:AddInput({
    Name = "Player Name",
    Description = "Enter a name",
    Placeholder = "Type here...",
    Default = "",
    Flag = "PlayerName",
    Callback = function(Value)
        print("Input:", Value)
    end
})
```

  Option          Type       Description
  --------------- ---------- -------------------------------------
  `Name`          string     Element name.
  `Description`   string     Description.
  `Placeholder`   string     Placeholder text.
  `Default`       string     Initial text.
  `Flag`          string     Unique identifier.
  `Callback`      function   Callback associated with the input.

### Keybind

``` lua
MainCard:AddKeybind({
    Name = "Toggle Feature",
    Description = "Press a key to activate",
    Default = "RightShift",
    Flag = "ToggleFeatureKey",
    Save = true,
    Changed = function(Key)
        print("Key changed:", Key)
    end,
    Callback = function(Key)
        print("Key pressed:", Key)
    end
})
```

  Option          Type       Description
  --------------- ---------- ------------------------------------------
  `Name`          string     Element name.
  `Description`   string     Description.
  `Default`       string     Initial key; defaults to `"None"`.
  `Flag`          string     Unique identifier.
  `Save`          boolean    Whether the value is saved in configs.
  `Changed`       function   Called when the keybind value changes.
  `Callback`      function   Called when the assigned key is pressed.

### Button

``` lua
MainCard:AddButton({
    Name = "Example Button",
    Description = "Run an action",
    Text = "Click Me",
    Badge = "NEW",
    Callback = function()
        print("Button clicked")
    end
})
```

  Option          Type       Description
  --------------- ---------- ------------------------------------
  `Name`          string     Button name.
  `Description`   string     Description.
  `Text`          string     Button label; defaults to `"Run"`.
  `Badge`         string     Optional badge text.
  `Callback`      function   Function called when clicked.

### Separator

``` lua
MainCard:AddSeparator("Movement Settings")
```

Adds a visual separator with optional text.

## Window Methods

  ------------------------------------------------------------------------
  Method                               Description
  ------------------------------------ -----------------------------------
  `Window:Notify(options)`             Displays a notification.

  `Window:SetVisible(boolean)`         Shows or hides the window.

  `Window:Toggle()`                    Toggles window visibility.

  `Window:SaveConfig(name)`            Saves the current configuration.

  `Window:LoadConfig(name)`            Loads a saved configuration.

  `Window:SetNotifications(boolean)`   Enables or disables notifications.

  `Window:SetStatBar(boolean/table)`   Controls the status bar and its
                                       items.

  `Window:SetWatermark(boolean)`       Shows or hides the watermark.

  `Window:SetKeybindList(boolean)`     Shows or hides the keybind list.

  `Window:AddSettingsTab(options)`     Adds a built-in settings tab.

  `Window:OnUnload(function)`          Registers a function to run when
                                       unloaded.

  `Window:Unload()`                    Unloads the UI library.
  ------------------------------------------------------------------------

### Notifications

``` lua
Window:Notify({
    Title = "Atlas",
    Text = "Settings saved!",
    Type = "success"
})
```

Supported notification types:

-   `"success"` or `"ok"`
-   `"off"`
-   `"error"`
-   `"info"` (default)

### Visibility

``` lua
Window:SetVisible(true)
Window:SetVisible(false)

-- Toggle visibility
Window:Toggle()
```

### Configuration

``` lua
Window:SaveConfig("MyConfig")
Window:LoadConfig("MyConfig")
```

Configuration storage depends on the file functions supported by the
environment running the library.

### Unload Callback

``` lua
Window:OnUnload(function()
    print("Atlas UI unloaded")
end)

Window:Unload()
```

## Settings Tab

Add a built-in settings tab:

``` lua
Window:AddSettingsTab({
    Name = "Settings",
    Icon = "tune"
})
```

The built-in tab includes:

-   Menu keybind
-   Notifications toggle
-   Keybind list toggle
-   Watermark toggle
-   Stat bar toggle
-   Config name input
-   Save, Load, and Unload buttons

## Icons

The library supports:

-   Built-in icon names, such as `"dashboard"` and `"user"`.
-   Roblox asset IDs, such as `"rbxassetid://123456789"`.
-   Nebula Icons format, such as `"Lucide:house"`, `"Phosphor:hand"`,
    and `"Material:view_in_ar"`.

## Notes

-   Use a unique `Flag` for each element that needs to be accessed or
    saved.
-   Elements with a valid `Flag` can expose `Get()` and `Set(value)`
    methods.
-   Dropdown elements expose `SetOptions(items)`.
-   `Window.Flags` provides access to registered flagged elements.
-   On touch-only devices, the keybind list defaults to hidden when
    `KeybindList` is not specified.
-   Keep callbacks lightweight and handle errors in your own callback
    code.
-   Only use the library in environments and projects where you have
    permission to do so.

## License

Add your preferred license here (for example, MIT) before publishing the
repository.
