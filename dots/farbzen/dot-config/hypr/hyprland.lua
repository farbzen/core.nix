local function want(module)
  local function requiref(mod)
    require(mod)
  end

  pcall(requiref, module)
end

hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("QT_QPA_PLATFORMTHEME_QT6", "gtk3")

hl.config({
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
  },
})

hl.layer_rule({ match = { namespace = "dms" }, no_anim = true })
hl.layer_rule({ match = { namespace = "launcher" }, blur = true, ignore_alpha = 0 })
hl.layer_rule({ no_screen_share = true, match = { namespace = "(dms:dankisland:dismiss)" } })

require("dms.colors")
require("dms.layout")
require("dms.cursor")
require("dms.input")
require("dms.binds")
require("dms.binds-user")
require("dms.windowrules")

hl.exec_cmd("dbus-update-activation-environment --systemd XDG_SESSION_TYPE")
hl.exec_cmd("kdeconnectd")

want("outputs")
want("startup")
