import os
from collections.abc import Callable

import libqtile.resources
from libqtile import bar, hook, layout, qtile, widget
from libqtile.config import Click, Drag, Group, Key, Match, Output, Screen
from libqtile.lazy import lazy

mod = "mod4"
bmount = "ghostty -e bashmount"
browser = "zen"
editor = "ghostty -e nvim"
launcher = "rofi -show drun"
myFiles = "thunar"
rofiCalc = "rofi -show calc -modi calc -no-show-match -no-sort"
terminal = "ghostty"

# A function for toggling between MAX and MONADTALL layouts
@lazy.function
def maximize_by_switching_layout(qtile):
    current_layout_name = qtile.current_group.layout.name
    if current_layout_name == 'monadtall':
        qtile.current_group.layout = 'max'
    elif current_layout_name == 'max':
        qtile.current_group.layout = 'monadtall'

# ------------- Sticky Windows --------------------
sticky_windows = []

@lazy.function
def toggle_sticky_windows(qtile, window=None):
    if window is None:
        window = qtile.current_screen.group.current_window
    if window in sticky_windows:
        sticky_windows.remove(window)
    else:
        sticky_windows.append(window)
    return window

@hook.subscribe.setgroup
def move_sticky_windows():
    for window in sticky_windows:
        window.togroup()
    return

@hook.subscribe.client_killed
def remove_sticky_windows(window):
    if window in sticky_windows:
        sticky_windows.remove(window)

@hook.subscribe.client_managed
def auto_sticky_windows(window):
    info = window.info()
    if (info['wm_class'] == ['Toolkit', 'zen'] and info['name'] == 'Picture-in-Picture'):
        window.keep_above()
        sticky_windows.append(window)

@lazy.function
def float_to_front(qtile):
    for group in qtile.groups:
        for window in group.windows:
            if window.floating:
                window.bring_to_front()

keys = [
    # A list of available commands that can be bound to keys can be found
    # at https://docs.qtile.org/en/latest/manual/config/lazy.html

    # Movement
    # Switch between windows
    Key([mod], "h", lazy.layout.left(), desc="Move focus to left"),
    Key([mod], "l", lazy.layout.right(), desc="Move focus to right"),
    Key([mod], "j", lazy.layout.down(), desc="Move focus down"),
    Key([mod], "k", lazy.layout.up(), desc="Move focus up"),
    Key([mod], "space", lazy.layout.next(), desc="Move window focus to other window"),
    # Move windows between left/right columns or move up/down in current stack.
    # Moving out of range in Columns layout will create new column.
    Key([mod, "shift"], "h", lazy.layout.shuffle_left(), desc="Move window to the left"),
    Key([mod, "shift"], "l", lazy.layout.shuffle_right(), desc="Move window to the right"),
    Key([mod, "shift"], "j", lazy.layout.shuffle_down(), desc="Move window down"),
    Key([mod, "shift"], "k", lazy.layout.shuffle_up(), desc="Move window up"),
    # Grow windows. If current window is on the edge of screen and direction
    # will be to screen edge - window would shrink.
    Key([mod, "control"], "h", lazy.layout.grow_left(), desc="Grow window to the left"),
    Key([mod, "control"], "l", lazy.layout.grow_right(), desc="Grow window to the right"),
    Key([mod, "control"], "j", lazy.layout.grow_down(), desc="Grow window down"),
    Key([mod, "control"], "k", lazy.layout.grow_up(), desc="Grow window up"),
    Key([mod], "n", lazy.layout.normalize(), desc="Reset all window sizes"),
    Key([mod], "b", lazy.hide_show_bar(position='all'), desc="Toggles the bar to show/hide"),
    # Toggle between split and unsplit sides of stack.
    # Split = all windows displayed
    # Unsplit = 1 window displayed, like Max layout, but still with
    # multiple stack panes
    Key(
        [mod, "shift"],
        "Return",
        lazy.layout.toggle_split(),
        desc="Toggle between split and unsplit sides of stack",
    ),
    Key([mod], "m", maximize_by_switching_layout(), desc="Maximixe the current window"),

    # Applications
    Key([mod], "e", lazy.spawn(myFiles), desc="Launch file manager"),
    Key([mod], "f1", lazy.spawn(bmount), desc="Launch bashmount"),
    Key([mod], "Return", lazy.spawn(terminal), desc="Launch terminal"),
    Key([mod], "semicolon", lazy.spawn(rofiCalc), desc="Rofi emoji menu"),
    Key([mod], "w", lazy.spawn(browser), desc="Launch browser"),

    # Toggle between different layouts as defined below
    Key([mod], "backslash", lazy.next_layout(), desc="Toggle between layouts"),
    Key([mod], "q", lazy.window.kill(), desc="Kill focused window"),
    Key(
        [mod],
        "f",
        lazy.window.toggle_fullscreen(),
        desc="Toggle fullscreen on the focused window",
    ),
    Key([mod], "s", toggle_sticky_windows(), desc="Toggle current window sticky"),
    Key([mod], "t", lazy.window.toggle_floating(), desc="Toggle floating on the focused window"),
    Key([mod, "control"], "r", lazy.reload_config(), desc="Reload the config"),
    Key([mod, "control"], "q", lazy.spawn("rpowermenu"), desc="Shutdown Qtile"),
    Key([mod], "r", lazy.spawn(launcher), desc="Spawn a command using a prompt widget"),
    Key([mod, "control"], "1", lazy.window.keep_above(), desc="Keep current window above others"),
    Key([mod], "z", float_to_front(), desc="Move floating windows to the top"),

    # Volume & brightness controls
    Key([], "XF86AudioRaiseVolume", lazy.spawn("volume up"), desc="Increase volume"),
    Key([], "XF86AudioLowerVolume", lazy.spawn("volume down"), desc="Decrease volume"),
    Key([], "XF86AudioMute", lazy.spawn("volume mute"), desc="Toggle mute"),
    Key([], "XF86MonBrightnessUp", lazy.spawn("backlight up"), desc="Increase brightness"),
    Key([], "XF86MonBrightnessDown", lazy.spawn("backlight down"), desc="Decrease brightness"),
]

# Add key bindings to switch VTs in Wayland.
# We can't check qtile.core.name in default config as it is loaded before qtile is started
# We therefore defer the check until the key binding is run by using .when(func=...)
for vt in range(1, 8):
    keys.append(
        Key(
            ["control", "mod1"],
            f"f{vt}",
            lazy.core.change_vt(vt).when(func=lambda: qtile.core.name == "wayland"),
            desc=f"Switch to VT{vt}",
        )
    )

groups = []
group_names = [i for i in "12345"]
group_labels = [ "" for i in range(len(group_names)) ]

for i in range(len(group_names)):
    groups.append(
        Group(
            name=group_names[i],
            label=group_labels[i],
            layout="monadtall",
        )
    )

for i in groups:
    keys.extend(
        [
            # mod + group number = switch to group
            Key(
                [mod],
                i.name,
                lazy.group[i.name].toscreen(),
                desc=f"Switch to group {i.name}",
            ),
            # mod + shift + group number = switch to & move focused window to group
            Key(
                [mod, "shift"],
                i.name,
                lazy.window.togroup(i.name, switch_group=True),
                desc=f"Switch to & move focused window to group {i.name}",
            ),
            # Or, use below if you prefer not to switch to that group.
            # # mod + shift + group number = move focused window to group
            # Key([mod, "shift"], i.name, lazy.window.togroup(i.name),
            #     desc="move focused window to group {}".format(i.name)),
        ]
    )

layouts = [
    layout.Columns(border_focus_stack=["#d75f5f", "#8f3d3d"], border_width=4),
    layout.Max(),
    # Try more layouts by unleashing below layouts.
    # layout.Stack(num_stacks=2),
    # layout.Bsp(),
    # layout.Matrix(),
    layout.MonadTall(),
    # layout.MonadWide(),
    # layout.RatioTile(),
    # layout.Tile(),
    # layout.TreeTab(),
    # layout.VerticalTile(),
    # layout.Zoomy(),
]

#---------------------- Widgets ----------------------#
widget_defaults = dict(
    font="GeistMonoNerdFontPropo Bold",
    fontsize=14,
    padding=0,
    background="#1A1B26",
)

extension_defaults = widget_defaults.copy()

def init_widgets_list():
    widgets_list = [
        widget.Spacer(
            length=15,
            background='#1A1B26',
        ),
        widget.Image(
            filename='~/.config/qtile/assets/launcher_icon.png',
            margin = 2,
            background='#1A1B26',
            mouse_callbacks={'Button1': lambda: qtile.cmd_spawn('pmenu')},
        ),
        widget.Image(
            filename='~/.config/qtile/assets/curve_right.png',
        ),
        widget.GroupBox(
            font="Symbols Nerd Font",
            fontsize=24,
            borderwidth=3,
            highlight_method='block',
            active='#FF9E64',
            block_highlight_text_color="#BB9AF7",
            highlight_color='#7AA2F7',
            inactive='#1A1B26',
            foreground='#C0CAF5',
            background='#292E42',
            this_current_screen_border='#292E42',
            this_screen_border='#292E42',
            other_current_screen_border='#292E42',
            other_screen_border='#292E42',
            urgent_border='#292E42',
            rounded=True,
            disable_drag=True,
        ),
        widget.Spacer(
            length=8,
            background='#292E42',
        ),
        widget.Image(
            filename='~/.config/qtile/assets/slant_right.png',
        ),
        widget.CurrentLayout(
            mode = 'icon',
            custom_icon_paths=["~/.config/qtile/assets/layout"],
            background='#292E42',
            scale=0.50,
        ),
        widget.Spacer(
            length=4,
            background='#292E42',
        ),
        widget.CurrentLayout(
            mode='text',
            fontsize = 14,
            background='#292E42',
            foreground='#9D7CD8',
        ),
        widget.Image(
            filename='~/.config/qtile/assets/curve_left.png',
        ),
        widget.TextBox(
            text=" ",
            font="Symbols Nerd Font",
            fontsize=20,
            background='#1A1B26',
            foreground='#1ABC9C',
            # mouse_callbacks={'Button1': lambda: qtile.cmd_spawn(myLauncher)},
        ),
        widget.TextBox(
            fmt='Search',
            background='#1A1B26',
            font="GeistMono Nerd Font Propo Bold",
            fontsize=14,
            foreground='#1ABC9C',
            # mouse_callbacks={'Button1': lambda: qtile.cmd_spawn(myLauncher)},
        ),
        widget.Image(
            filename='~/.config/qtile/assets/right_half_circle.png',
        ),
        widget.WindowName(
            font="GeistMono Nerd Font Propo Bold",
            fontsize=14,
            empty_group_string="Desktop",
            max_chars=130,
            background='#292E42',
            foreground='#7DCFFF',
        ),
        widget.Image(
            filename='~/.config/qtile/assets/left_half_circle.png',
        ),
        widget.Systray(
            background='#1A1B26',
            fontsize=2,
        ),
        widget.TextBox(
            text=' ',
            background='#1A1B26',
        ),
        widget.Image(
            filename='~/.config/qtile/assets/curve_right.png',
            background='#292E42',
        ),
        widget.TextBox(
            text="󰘚",
            font="Symbols Nerd Font",
            fontsize=20,
            background='#292E42',
            foreground='#FF9E64',
        ),
        widget.Memory(
            background='#292E42',
            format='{MemUsed: .0f}{mm}',
            foreground='#7AA2F7',
            font="GeistMono Nerd Font Propo Bold",
            fontsize=14,
            update_interval=5,
        ),
        widget.Image(
            filename='~/.config/qtile/assets/slant_left.png',
        ),
        widget.Spacer(
            length=8,
            background='#292E42',
        ),
        widget.TextBox(
            text="󰁹",
            font="Symbols Nerd Font",
            fontsize=20,
            background='#292E42',
            foreground='#FF9E64',
        ),
        widget.Battery(
            font="GeistMono Nerd Font Propo Bold",
            format='{percent: 2.0%} {char}',
            discharge_char='',
            empty_char='󰈿',
            charge_char='',
            full_char='󰉁',
            not_charging_char='',
            fontsize=14,
            background='#292E42',
            foreground='#7AA2F7',
            charging_foreground='#73DACA',
            low_foreground='#DB4B4B',
            notify_below=17,
            notification_timeout=0
        ),
        widget.Image(
            filename='~/.config/qtile/assets/slant_left.png',
        ),
        widget.Spacer(
            length=8,
            background='#292E42',
        ),
        widget.TextBox(
            text="",
            font="Symbols Nerd Font",
            fontsize=20,
            background='#292E42',
            foreground='#FF9E64',
        ),
        widget.Volume(
            font="GeistMono Nerd Font Propo Bold",
            fontsize=14,
            background='#292E42',
            foreground='#7AA2F7',
            unmute_format=" {volume}%",
            mute_format="M",
        ),
        widget.Image(
            filename='~/.config/qtile/assets/slant_left.png',
            background='#292E42',
        ),
        widget.TextBox(
            text=" ",
            font="Symbols Nerd Font",
            fontsize=20,
            background='#292E42',
            foreground='#FF9E64',
            mouse_callbacks = {
                'Button1': lambda: qtile.cmd_spawn('notify-date')
            },
        ),
        widget.Clock(
            format='%I:%M %p',
            background='#292E42',
            foreground='#7AA2F7',
            font="GeistMono Nerd Font Propo Bold",
            fontsize=14,
            mouse_callbacks = {
                'Button1': lambda: qtile.cmd_spawn('notify-date')
            },
        ),
        widget.Spacer(
            length=18,
            background='#292E42',
        ),
    ]
    return widgets_list

def init_widgets_screen():
    widgets_screen1 = init_widgets_list()
    return widgets_screen1

logo = os.path.join(os.path.dirname(libqtile.resources.__file__), "logo.png")
screens = [
    Screen(
        top=bar.Bar(
            init_widgets_screen(),
            margin=[8, 12, 8, 12],
            size=24,
        ),
        background="#000000",
        wallpaper=logo,
        wallpaper_mode="center",
        # You can uncomment this variable if you see that on X11 floating resize/moving is laggy
        # By default we handle these events delayed to already improve performance, however your system might still be struggling
        # This variable is set to None (no cap) by default, but you can set it to 60 to indicate that you limit it to 60 events per second
        # x11_drag_polling_rate = 60,
    ),
]

# Instead of screens, you can define a function here to specify which Screen
# should correspond to which Output.
fake_screens: list[Screen] | None = None

# Instead of screens or fake screens, you can define a function here that
# returns a list of Screen objects based on the list of Outputs; that way you
# can decide based on e.g. the number of screens, or which ports are plugged
# in exactly what do render in each bar for each screen.
generate_screens: Callable[[list[Output]], list[Screen]] | None = None

# Drag floating layouts.
mouse = [
    Drag([mod], "Button1", lazy.window.set_position_floating(), start=lazy.window.get_position()),
    Drag([mod], "Button3", lazy.window.set_size_floating(), start=lazy.window.get_size()),
    Click([mod], "Button2", lazy.window.bring_to_front()),
]

dgroups_key_binder = None
dgroups_app_rules = []  # type: list
follow_mouse_focus = True
bring_front_click = False
floats_kept_above = True
cursor_warp = False
floating_layout = layout.Floating(
    float_rules=[
        # Run the utility of `xprop` to see the wm class and name of an X client.
        *layout.Floating.default_float_rules,
        Match(wm_class="confirmreset"),  # gitk
        Match(wm_class="makebranch"),  # gitk
        Match(wm_class="maketag"),  # gitk
        Match(wm_class="ssh-askpass"),  # ssh-askpass
        Match(title="branchdialog"),  # gitk
        Match(title="pinentry"),  # GPG key password entry
    ]
)
auto_fullscreen = True
focus_on_window_activation = "smart"
focus_previous_on_window_remove = False
reconfigure_screens = True

# How long (in seconds) to wait after a screen change event before firing the
# screen_change hook, coalescing bursts of events into a single one.
screen_change_debounce_timeout = 1

# If things like steam games want to auto-minimize themselves when losing
# focus, should we respect this or not?
auto_minimize = True

# When using the Wayland backend, this can be used to configure input devices.
wl_input_rules = None

# xcursor theme (string or None) and size (integer) for Wayland backend
wl_xcursor_theme = None
wl_xcursor_size = 24

idle_timers = []  # type: list
idle_inhibitors = []  # type: list

# XXX: Gasp! We're lying here. In fact, nobody really uses or cares about this
# string besides java UI toolkits; you can see several discussions on the
# mailing lists, GitHub issues, and other WM documentation that suggest setting
# this string if your java app doesn't work correctly. We may as well just lie
# and say that we're a working one by default.
#
# We choose LG3D to maximize irony: it is a 3D non-reparenting WM written in
# java that happens to be on java's whitelist.
wmname = "LG3D"
