# Touch profiles

Open **Options → Touch** in OpenGMoS to enable touch input, change horizontal
and vertical sensitivity, and configure on-screen buttons and press feedback.
In an active map, **Apply and edit layout** opens the layout editor. Tap a
button to select it, drag it to move it, or drag its highlighted lower-right
handle to resize it. The **Grid** and **Snap** switches control guides and
alignment independently. Tap **Visibility**, then tap a button to hide or
show it. Tap **Save** to return to the game.

The default halves of the screen control movement and view. Hold the on-screen
**Q** button and use a second finger to select an item from the spawn menu.
**Z**, **Ctrl**, **Mouse 1**, **Mouse 2**, **Wheel Up**, and **Wheel Down** use
the same bindings as the corresponding hardware controls.
Hold either attack button and drag that finger to aim while a second finger
controls movement.

## Profile format

OpenGMoS writes version 1 JSON profiles in the active game's `touch` directory.
Set `touch_config_file` to a filename such as `tablet.json` and use
`touch_reloadconfig` to reread it. The default for Garry's Mod is
`garrysmod/touch/default.json`. It is created when you first use touch.
A missing profile imports its matching older JSON or CFG from the game's
`cfg` directory. The original `cfg/touch.json` and `cfg/touch.cfg` map to
`touch/default.json`. Legacy files stay in place. Use `touch_loaddefaults`
to rebuild the current profile from the built-in layout.

Distribute the PNG files in `garrysmod/touch/` together with the compatible
OpenGMoS build. The engine creates or migrates the default profile on each
installation so updates can preserve the player's layout.

```json
{
  "version": 1,
  "settings": {
    "sensitivity_x": 120,
    "sensitivity_y": 90,
    "button_animation": true,
    "show_grid": true,
    "snap_to_grid": true
  },
  "buttons": [
    {"name": "move", "type": "move", "bounds": [0, 0, 0.5, 1]},
    {"name": "look", "type": "look", "bounds": [0.5, 0, 1, 1]},
    {
      "name": "undo",
      "type": "key",
      "key": "z",
      "image": "touch/undo.png",
      "bounds": [0.19, 0.04, 0.25, 0.14],
      "rgba": [255, 255, 255, 205],
      "visible": true,
      "animate": false
    }
  ]
}
```

Button bounds are normalized as `[left, top, right, bottom]`. Later entries
take priority where buttons overlap. The `key` type accepts engine binding
names such as `q`, `ctrl`, `mouse1`, and `mwheelup`. The `command`
type accepts a console command in the `command` field. Set `toggle` to
`true` for a key or hold-style command that should remain active until its
next tap. Each button can disable animation with `"animate": false`, and
the global `touch_button_animation` option controls feedback for the whole
profile. Press animation changes the drawing only. Set `look_on_drag` to
`true` or `false` to choose whether dragging a held action also aims.

PNG filenames are relative to the active game directory. Copy custom images
to `garrysmod/touch/` and reference them as `touch/name.png`. Images retain
their aspect ratio and alpha channel. Legacy VGUI material names remain
supported. The stock quick-save and quick-load buttons from older layouts
are removed on import. Controls with a custom binding or image are retained.
Use `touch_reloadconfig` after editing the file outside the game.
