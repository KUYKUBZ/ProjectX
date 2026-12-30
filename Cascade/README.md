# Cascade UI

A Lua UI library for Roblox. This README documents the public module API and component properties found in `Cascade.luau`.

> **API accuracy note:** the library exposes component constructors and reactive properties. It does not define universal `:Get()` / `:Set()` methods for every element. Read and write the `Value` property instead. The helper functions below provide optional `Get` / `Set` wrappers without changing the library.

## Contents

- [Installation](#installation)
- [Quick start](#quick-start)
- [Module API](#module-api)
- [Component overview](#component-overview)
- [Element properties and callbacks](#element-properties-and-callbacks)
- [Value API: get, set, and defaults](#value-api-get-set-and-defaults)
- [Element reference](#element-reference)
- [Layout components](#layout-components)
- [Window and tab navigation](#window-and-tab-navigation)
- [Theme and accent](#theme-and-accent)
- [Important notes](#important-notes)

## Installation

```lua
local Cascade = loadstring(game:HttpGet("YOUR_RAW_CASCADE_URL"))()
```

The URL above is a placeholder. Replace it with the raw URL of the hosted module.

## Quick start

```lua
local UI = Cascade.New({
    Title = "My Project",
    Subtitle = "Example interface",
    Theme = Cascade.Themes.Dark,
    Accent = Cascade.Accents.Blue,
})

local tab = Cascade.Components.Tab(UI, {
    Title = "Main",
    Selected = true,
})

local page = tab.Page -- the tab creates/owns a Page
local toggle = Cascade.Components.Toggle(page, {
    Label = "Enable feature",
    Value = false,

    ValueChanged = function(element, value)
        print("Toggle:", value)
    end,
})

local slider = Cascade.Components.Slider(page, {
    Label = "Speed",
    Minimum = 0,
    Maximum = 100,
    Value = 25,

    ValueChanged = function(element, value)
        print("Speed:", value)
    end,
})

local button = Cascade.Components.Button(page, {
    Label = "Run",
    State = "Primary",

    Pushed = function(element)
        print("Button pressed")
    end,
})
```

## Module API

The returned module contains these public members:

| Member | Description |
|---|---|
| `Cascade.New(config?)` | Creates a window and returns its reactive window object. |
| `Cascade.Component(config?)` | Creates a standalone component wrapper using the supplied `Parent`, `Theme`, and `Accent`. |
| `Cascade.RegisterComponent(name, constructor)` | Registers a custom component constructor. |
| `Cascade.Components` | Table of built-in component constructors. |
| `Cascade.Themes` | Built-in theme definitions (`Dark`, `Light`). |
| `Cascade.Accents` | Built-in accent definitions. |
| `Cascade.Symbols` | Symbol/image asset lookup table. |
| `Cascade.Creator` | Internal instance-creation helper exposed by the module. |
| `Cascade.Binder` | Internal reactive binding helper exposed by the module. |

### Built-in component constructors

Constructors are called in this form:

```lua
local element = Cascade.Components.ComponentName(parent, config)
```

The source exports these component names:

```lua
Window
Section
Tab
PageSection
Form
Row
HStack
VStack
TitleStack
Label
Symbol
Toggle
TextField
KeybindField
Slider
Button
Stepper
RadioButtonGroup
PopUpButton
PullDownButton
Page
Notification
```

`Window` is normally created with `Cascade.New()`. Other components are created through `Cascade.Components`.

## Component overview

| Component | Purpose |
|---|---|
| `Window` | Main window, title bar, sidebar and content area. |
| `Tab` | Sidebar tab; owns or receives a page. |
| `Page` | Scrollable content container. |
| `Section` | Collapsible sidebar group. |
| `PageSection` | Page-level section/container. |
| `Form` | Form-style grouping container. |
| `Row` | Horizontal row container. |
| `HStack` | Horizontal stack. |
| `VStack` | Vertical stack. |
| `TitleStack` | Title/subtitle text grouping. |
| `Label` | Text label. |
| `Symbol` | Image/symbol element. |
| `Toggle` | Boolean switch. |
| `TextField` | Editable text input. |
| `KeybindField` | Keyboard key binding input. |
| `Slider` | Continuous numeric slider. |
| `Button` | Clickable action button. |
| `Stepper` | Numeric value control with step increments. |
| `RadioButtonGroup` | Single-choice radio group. |
| `PopUpButton` | Popup option selector; supports single or multiple selection via `Maximum`. |
| `PullDownButton` | Menu/pulldown option selector. |
| `Notification` | Notification component. |

## Element properties and callbacks

Most components accept a configuration table. The library wraps configuration fields as reactive properties, so assigning a supported property after creation updates the UI.

### Common properties

| Property | Meaning |
|---|---|
| `Label` | Visible element label (where supported). |
| `Value` | Current value for value-based controls. |
| `ValueChanged` | Callback invoked when the control value changes. |
| `Placeholder` | Placeholder text for input controls. |
| `Theme` | Theme definition inherited from the parent by default. |
| `Parent` | Parent instance/container, mainly for standalone components. |

### Callback signatures

```lua
ValueChanged = function(element, newValue)
    print(newValue)
end
```

Used by `Toggle`, `TextField`, `KeybindField`, `Slider`, `Stepper`, `RadioButtonGroup`, `PopUpButton`, and `PullDownButton`.

Button uses a different callback:

```lua
Pushed = function(element)
    print("Clicked")
end
```

TextField also supports:

```lua
TextChanged = function(element, currentText)
    print(currentText)
end
```

`TextChanged` is tied to the text object's change signal. `ValueChanged` runs when the wrapped `Value` is updated (including when focus is lost and the field value is committed).

KeybindField also supports:

```lua
BindPressed = function(element, keyCode, isReleased, inputObject)
    print(keyCode, isReleased)
end
```

`BindPressed` is called when the configured key is pressed/released. The callback's third argument is `false` on press and `true` on release.

## Value API: get, set, and defaults

### Native API

Value-based elements expose their current value through `.Value`:

```lua
-- GET
local current = toggle.Value

-- SET
toggle.Value = true

-- Listen for changes
toggle.ValueChanged = function(element, newValue)
    print("Changed:", newValue)
end
```

There are no native universal `element:Get()` or `element:Set(value)` methods in the source. Use `.Value`.

### Optional Get / Set helper

If you prefer method-style access, add this helper to your own script:

```lua
local function Get(element)
    return element.Value
end

local function Set(element, value)
    element.Value = value
    return element
end

-- Example
print(Get(toggle))
Set(toggle, true)
```

### Default values

Set `Value` in the configuration before creating the component. The following defaults are applied by the source when the field is omitted:

| Element | Default `Value` |
|---|---|
| `Toggle` | `false` |
| `TextField` | `""` |
| `KeybindField` | No explicit default assigned by the component |
| `Slider` | `0` |
| `Stepper` | `0` |
| `RadioButtonGroup` | No explicit default assigned by the component |
| `PopUpButton` | No explicit default assigned by the component |
| `PullDownButton` | No explicit default assigned by the component |

For selectors, `Options` and selection indexes are separate from the option labels. Check the examples below.

## Element reference

### Toggle

A boolean switch.

**Configuration**

| Property | Default | Description |
|---|---:|---|
| `Label` | — | Text label. |
| `Value` | `false` | Initial boolean state. |
| `ValueChanged` | — | `function(element, boolean)` |

```lua
local toggle = Cascade.Components.Toggle(page, {
    Label = "Enabled",
    Value = true,
    ValueChanged = function(element, value)
        print("Enabled:", value)
    end,
})

toggle.Value = false
print(toggle.Value)
```

### TextField

An editable text input.

| Property | Default | Description |
|---|---|---|
| `Value` | `""` | Initial text. |
| `Placeholder` | `"Placeholder"` | Placeholder text. |
| `ValueChanged` | — | `function(element, text)` |
| `TextChanged` | — | `function(element, text)` |

```lua
local input = Cascade.Components.TextField(page, {
    Value = "Hello",
    Placeholder = "Enter text",

    ValueChanged = function(element, value)
        print("Committed:", value)
    end,

    TextChanged = function(element, text)
        print("Typing:", text)
    end,
})

input.Value = "Updated text"
print(input.Value)
```

### KeybindField

A keyboard binding input.

| Property | Default | Description |
|---|---|---|
| `Value` | — | `Enum.KeyCode` value. |
| `Placeholder` | `"Press a key"` | Hint shown before/while selecting. |
| `ValueChanged` | — | `function(element, keyCode)` |
| `BindPressed` | — | `function(element, keyCode, isReleased, inputObject)` |

```lua
local keybind = Cascade.Components.KeybindField(page, {
    Value = Enum.KeyCode.RightShift,
    Placeholder = "Choose a key",

    ValueChanged = function(element, keyCode)
        print("Bound:", keyCode.Name)
    end,

    BindPressed = function(element, keyCode, isReleased)
        if keyCode == Enum.KeyCode.RightShift and not isReleased then
            print("Key pressed")
        end
    end,
})

keybind.Value = Enum.KeyCode.LeftAlt
print(keybind.Value)
```

### Slider

A numeric slider.

| Property | Default | Description |
|---|---:|---|
| `Value` | `0` | Initial number. |
| `Minimum` | `0` | Lower bound. |
| `Maximum` | `1` | Upper bound. |
| `ValueChanged` | — | `function(element, number)` |

```lua
local slider = Cascade.Components.Slider(page, {
    Label = "Volume",
    Minimum = 0,
    Maximum = 100,
    Value = 50,

    ValueChanged = function(element, value)
        print("Volume:", value)
    end,
})

slider.Value = 75
print(slider.Value)
```

The source uses `Minimum` and `Maximum`. It does not define a `Step` property for `Slider`.

### Button

A clickable button.

| Property | Default | Description |
|---|---|---|
| `Label` | `"Label"` | Button text. |
| `State` | `"Primary"` | Visual state: `Primary`, `Secondary`, or `Destructive`. |
| `Pushed` | — | `function(element)` |

```lua
local button = Cascade.Components.Button(page, {
    Label = "Execute",
    State = "Primary",

    Pushed = function(element)
        print("Executed")
    end,
})
```

### Stepper

A numeric control with increment/decrement behavior.

| Property | Default | Description |
|---|---:|---|
| `Value` | `0` | Initial number. |
| `Step` | `0.1` | Increment/decrement amount. |
| `Minimum` | `0` | Lower bound. |
| `Maximum` | — | Upper bound; configure this for a bounded stepper. |
| `ValueChanged` | — | `function(element, number)` |

```lua
local stepper = Cascade.Components.Stepper(page, {
    Label = "Amount",
    Minimum = 0,
    Maximum = 10,
    Step = 1,
    Value = 3,

    ValueChanged = function(element, value)
        print("Amount:", value)
    end,
})

stepper.Value = 5
```

### RadioButtonGroup

A radio-button group. `Value` represents the selected option value/index used by the component.

| Property | Default | Description |
|---|---|---|
| `Options` | `{}` | Array of option labels. |
| `Value` | — | Current selected option. |
| `ValueChanged` | — | `function(element, selectedValue)` |

```lua
local radio = Cascade.Components.RadioButtonGroup(page, {
    Options = {"Low", "Medium", "High"},
    Value = "Medium",

    ValueChanged = function(element, value)
        print("Selected:", value)
    end,
})

radio.Value = "High"
```

### PopUpButton

Popup selector. The implementation supports multiple selection when `Maximum` is greater than `1`.

| Property | Default | Description |
|---|---|---|
| `Options` | `{}` | Array of option labels. |
| `Value` | — | Selected option index, or a list of indexes for multi-select. |
| `Maximum` | `1` | Maximum number of selections; values greater than `1` enable multi-select behavior. |
| `Expanded` | `false` | Whether the popup is open. |
| `ValueChanged` | — | `function(element, selection)` |

```lua
local popup = Cascade.Components.PopUpButton(page, {
    Options = {"Normal", "Fast", "Slow"},
    Value = 1,
    Maximum = 1,

    ValueChanged = function(element, selectedIndex)
        print("Selected:", selectedIndex)
    end,
})

-- Select option by index
popup.Value = 2

-- Add an option at runtime
popup:Option("Turbo")

-- Remove option by index
popup:Remove(4)

-- Open/close
popup.Expanded = true
```

For multiple selection:

```lua
local multi = Cascade.Components.PopUpButton(page, {
    Options = {"A", "B", "C", "D"},
    Maximum = 4,
    Value = {1, 3},

    ValueChanged = function(element, selectedIndexes)
        print(selectedIndexes)
    end,
})
```

### PullDownButton

A pulldown menu selector.

| Property | Default | Description |
|---|---|---|
| `Options` | `{}` | Array of option labels. |
| `Value` | — | Selected option index. |
| `Expanded` | `false` | Whether the menu is open. |
| `ValueChanged` | — | `function(element, selectedIndex)` |

```lua
local menu = Cascade.Components.PullDownButton(page, {
    Options = {"First", "Second", "Third"},
    Value = 1,

    ValueChanged = function(element, selectedIndex)
        print("Selected:", selectedIndex)
    end,
})

menu.Value = 2
menu.Expanded = true
```

The source also provides `Option(value)` and `Remove(index)` on the pulldown object.

## Layout components

Layout components accept a parent/container and a configuration table. Their exact visual properties are applied from the supplied configuration.

### Section

A collapsible group.

| Property | Default | Description |
|---|---|---|
| `Title` | `"Section Title"` | Section title. |
| `Disclosure` | `true` | Show disclosure indicator. |
| `Expanded` | `true` | Initial expanded state. |

```lua
local section = Cascade.Components.Section(window, {
    Title = "Settings",
    Disclosure = true,
    Expanded = true,
})
```

### Tab

A sidebar tab.

| Property | Description |
|---|---|
| `Title` | Tab title. |
| `Icon` | Optional image asset id. |
| `Selected` | Whether the tab is initially selected. |
| `Page` | Existing Page component or page instance. |
| `PageProperties` | Configuration used to create the page when `Page` is omitted. |

```lua
local tab = Cascade.Components.Tab(window, {
    Title = "Settings",
    Selected = true,
})

-- Navigate this tab to another Page component
tab:Navigate(otherPage)
```

`Tab:Navigate(page)` expects a component whose `Type` is `"Page"`.

### Page

A scrollable content page. It can be supplied to a tab through `Page`, or created as a child container when needed.

### PageSection, Form, Row, HStack, VStack, TitleStack

These are structural/layout components. Their configuration is passed through to their underlying UI structure. They do not expose a common `Value` API.

Example pattern:

```lua
local row = Cascade.Components.Row(page, {})
local left = Cascade.Components.VStack(row, {})
local right = Cascade.Components.VStack(row, {})

Cascade.Components.Label(left, {
    Text = "Left column",
})

Cascade.Components.Label(right, {
    Text = "Right column",
})
```

### Label

```lua
local label = Cascade.Components.Label(page, {
    Text = "Information",
})
```

### Symbol

```lua
local symbol = Cascade.Components.Symbol(page, {
    Image = Cascade.Symbols.checkmark,
    Style = "Primary",
    Size = UDim2.fromOffset(20, 20),
})
```

`Symbol.Style` supports `Primary` and `Secondary`. Its default `Size` is `UDim2.fromOffset(20, 20)`.

## Window and tab navigation

### Window configuration

`Cascade.New(config)` creates the window. The source supports these window-level properties:

| Property | Description |
|---|---|
| `Title` | Window title. |
| `Subtitle` | Window subtitle. |
| `Searching` | Show/hide search field. |
| `Draggable` | Enable/disable dragging. |
| `Resizable` | Enable/disable resizing. |
| `Minimized` | Minimize/restore the window. |
| `Maximized` | Maximize/restore the window. |
| `Dropshadow` | Show/hide drop shadow. |
| `UIBlur` | Enable/disable the blur effect. |
| `WindowPill` | Show/hide the top pill. |
| `Theme` | Theme definition. |
| `Accent` | Accent definition. |

```lua
local window = Cascade.New({
    Title = "Cascade Demo",
    Subtitle = "Component showcase",
    Searching = true,
    Draggable = true,
    Resizable = true,
    Dropshadow = true,
    WindowPill = false,
    Theme = Cascade.Themes.Dark,
    Accent = Cascade.Accents.Blue,
})

window.Minimized = true
window.Minimized = false

window.Maximized = true
window.Maximized = false
```

## Theme and accent

The module exports:

```lua
Cascade.Themes.Dark
Cascade.Themes.Light
```

Accent definitions include:

```lua
Cascade.Accents.Blue
Cascade.Accents.Purple
Cascade.Accents.Pink
Cascade.Accents.Red
Cascade.Accents.Orange
Cascade.Accents.Yellow
Cascade.Accents.Green
Cascade.Accents.Graphite
```

Use them when creating a window:

```lua
local window = Cascade.New({
    Theme = Cascade.Themes.Dark,
    Accent = Cascade.Accents.Purple,
})
```

Theme and accent can also be assigned to the returned window object:

```lua
window.Theme = Cascade.Themes.Light
window.Accent = Cascade.Accents.Green
```

## Important notes

1. Property names are case-sensitive.
2. Numeric slider bounds are named `Minimum` and `Maximum` (not `Min` and `Max`).
3. `Slider` does not implement `Step` in this source. `Stepper` does.
4. `ValueChanged` callbacks receive `(element, newValue)`.
5. `Button` uses `Pushed(element)` rather than `ValueChanged`.
6. `PopUpButton` and `PullDownButton` store option selection as indexes. For example, `Value = 2` selects the second item.
7. `PopUpButton.Maximum > 1` enables multiple selected indexes.
8. The source has no universal native `Get()` / `Set()` methods. Use `.Value` or the optional helper in this README.
9. This README only documents behavior visible in the supplied source. It does not assume undocumented aliases such as `AddToggle`, `AddSlider`, `GetValue`, or `SetValue`.
