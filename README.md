# Text Set Settings Renderer (OpenMW)

A custom settings renderer for text lists. The mod does nothing on its own - it's a library/utility for other modders and mods to use.

<div align="center">
    <img src="preview.png">
</div>

Heavily based on urm's list renderer from [Attend Me](https://www.nexusmods.com/morrowind/mods/51232).

## Manual

### Adding Text Set to Your Project

There are two ways on how to use this:

1. Make this mod a dependency for your own mod. Then Text Set has to be loaded first
2. Drop `textSetRenderer.lua` in your mod and register it as a `MENU` script at the top of your `.omwscripts` file

I'm fine with the either.

### Using Text Set

Here's a snippet from `example.lua` which comes together with the renderer:

```lua
{
    key = "factions",
    name = "Some Factions",
    description = "This is a set-like map. Meaning, these values are actually indices of a { [text] = true } table.\n\n" ..
        "Any text you input will be cas to lowercase for ease of use down the line (it can be disabled).",
    renderer = "TextSet_V1",
    argument = {
        lower = true, -- optional, defaults to false
    },
    default = {
        -- [!] argument.lower does not lowercase the default values for you
        ["fighters guild"] = true,
        ["thieves guild"] = true,
    },
}
```

If you want to see how Text Set looks in the game yourself, uncomment the `PLAYER` script in `TextSetRenderer.omwscripts`.

## Credits

**Sosnoviy Bor** - Author  
**urm** - Author of the original list renderer ([Attend Me](https://www.nexusmods.com/morrowind/mods/51232))
