---@meta

---@class Hl_Dispatcher

---@alias Hl_Layout "dwindle"|"master"|"scrolling"|"monocle"

---@alias Hl_Color string|integer

---@alias Hl_Gaps integer|{ left: integer, right: integer, top: integer, bottom: integer }

---@alias Hl_Direction
---| "up"
---| "right"
---| "down"
---| "left"

---@class Hl_Bind_Device
---@field inclusive boolean
---@field list string[]

---@class (exact) Hl_Bind_Flags
---@field allow_input_capture? boolean
---@field auto_consuming?      boolean
---@field device?              Hl_Bind_Device
---@field description?         string
---@field dont_inhibit?        boolean
---@field drag?                boolean
---@field click?               boolean
---@field ignore_mods?         boolean
---@field locked?              boolean
---@field long_press?          boolean
---@field mouse?               boolean
---@field non_consuming?       boolean
---@field release?             boolean
---@field repeating?           boolean
---@field submap_universal?    boolean
---@field transparent?         boolean

---@private
---@class __Hl_Global_Pre
local hl <const> = {}

---@param bind    string
---@param handler Hl_Dispatcher|fun()
---@param flags?  Hl_Bind_Flags
hl.bind = function(bind, handler, flags) end

---@param cfg table
hl.config = function(cfg) end

---@param dispatcher Hl_Dispatcher
hl.dispatch = function(dispatcher) end

---@class Hl_Window

---@class Hl_Monitor
---@field name string
---@field x integer
---@field y integer
---@field width integer
---@field height integer

---@class Hl_Workspace
---@field name     string
---@field addressable_name string
---@field id       integer
---@field monitor  Hl_Monitor
---@field windows  integer
---@field visible  boolean
---@field special  boolean
---@field active   boolean
---@field has_urgent boolean
---@field fullscreen_mode integer
---@field has_fullscreen boolean
---@field is_persistent boolean
---@field is_empty boolean

---@alias Hl_Workspace_Selector string|Hl_Workspace

---@class _Hl_Animation_Data
---@field leaf    string
---@field enabled boolean
---@field speed   number
---@field style?  string

---@class Hl_Animation_Bezier : _Hl_Animation_Data
---@field bezier string

---@class Hl_Animation_Spring : _Hl_Animation_Data
---@field curve string

---@alias Hl_Animation_Data Hl_Animation_Bezier|Hl_Animation_Spring

---@param data Hl_Animation_Data
hl.animation = function(data) end

---@class Hl_Curve_Bezier
---@field type   "bezier"
---@field points { [1]: { [1]: number, [2]: number }, [2]: { [1]: number, [2]: number } }

---@class Hl_Curve_Spring
---@field type      "spring"
---@field mass      number
---@field stiffness number
---@field damping   number

---@alias Hl_Curve_Data Hl_Curve_Bezier|Hl_Curve_Spring

---@param name string
---@param data Hl_Curve_Data
hl.curve = function(name, data) end

---@param title string
---@param value string
hl.env = function(title, value) end

---@param cmd string
hl.exec_cmd = function(cmd) end

---@return Hl_Workspace
hl.get_active_workspace = function() end

---@overload fun(event: "hyprland.start",    handler: fun())
---@overload fun(event: "hyprland.shutdown", handler: fun())
---@overload fun(event: "window.active",     handler: fun(window: Hl_Window, focus_reason: integer))
---@overload fun(event: "window.fullscreen", handler: fun(window: Hl_Window))
---@overload fun(event: "workspace.created", handler: fun(workspace: Hl_Workspace))
---@overload fun(event: "workspace.special_active", handler: fun(workspace: Hl_Workspace, monitor: Hl_Monitor))
---@param event string
---@param handler fun(...: any)
hl.on = function(event, handler) end

---@alias Hl_Monitor_Position
---| "auto"
---| "auto-right"
---| "auto-left"
---| "auto-up"
---| "auto-down"
---| "auto-center-right"
---| "auto-center-left"
---| "auto-center-up"
---| "auto-center-down"

---@class Hl_Monitor_Data
---@field output string
---@field disabled? boolean
---@field mode? string|"preferred"|"highres"|"highrr"|"maxwidth"
---@field scale? number|"auto"
---@field transform? 0|1|2|3|4|5|6|7
---@field position? string|Hl_Monitor_Position
---@field mirror? string
---@field bitdepth? 8|10
---@field cm? string
---@field sdr_eotf? "default"|"gamma22"|"srgb"
---@field vrr? -1|0|1|2|3
---@field icc? string
---@field reserved_area? Hl_Gaps
---@field supports_wide_color? -1|0|1
---@field supports_hdr? -1|0|1
---@field sdrbrightness? number
---@field sdrsaturation? number
---@field sdr_min_luminance? number
---@field sdr_max_luminance? integer
---@field min_luminance? number
---@field max_luminance? integer
---@field max_avg_luminance? integer

---@param dat Hl_Monitor_Data
hl.monitor = function(dat) end

---@class Hl_Window_Match
---@field class?                     string
---@field content?                   string
---@field csd?                       boolean
---@field focus?                     boolean
---@field fullscreen?                boolean
---@field fullscreen_state_client?   integer
---@field fullscreen_state_internal? integer
---@field float?                     boolean
---@field group?                     boolean
---@field initial_class?             string
---@field initial_title?             string
---@field modal?                     boolean
---@field pin?                       boolean
---@field tag?                       string
---@field title?                     string
---@field workspace?                 any
---@field xdg_tag?                   string
---@field xwayland?                  boolean

---@class Hl_Window_Rules : Hl_Window_Rules_Effects
---@field name? string
---@field match Hl_Window_Match

---@class Hl_Window_Rules_Effects
---@field border_size? integer
---@field rounding?  Hl_Gaps
---@field opaque?    boolean
---@field workspace? string

---@class Hl_Workspace_Rules
---@field workspace     string
---@field animation?    string
---@field border_size?  integer
---@field decorate?     boolean
---@field default_name? string
---@field float_gaps?   Hl_Gaps
---@field gaps_in?      Hl_Gaps
---@field gaps_out?     Hl_Gaps
---@field layout?       Hl_Layout
---@field layout_opts?  table
---@field monitor?      string
---@field default?      boolean
---@field no_border?    boolean
---@field no_rounding?  boolean
---@field no_shadow?    boolean
---@field persistent?   boolean

---@param rules Hl_Workspace_Rules
hl.workspace_rule = function(rules) end

---@param rules Hl_Window_Rules
hl.window_rule = function(rules) end

-- == Dispatchers ============

---@private
---@class _Hl_Dsp
local dsp = {}

---@param cmd    string
---@param rules? Hl_Window_Rules_Effects
---@return Hl_Dispatcher
dsp.exec_cmd = function(cmd, rules) end

---@overload fun(data: { last: true }): Hl_Dispatcher
---@overload fun(data: { urgent_or_last: true }): Hl_Dispatcher
---@overload fun(data: { window: Hl_Window }): Hl_Dispatcher
---@overload fun(data: { workspace: Hl_Workspace|string, on_current_monitor?: boolean }): Hl_Dispatcher
---@overload fun(data: { monitor: Hl_Monitor }): Hl_Dispatcher
---@param data { direction: Hl_Direction }
---@return Hl_Dispatcher
dsp.focus = function(data) end

---@return Hl_Dispatcher
dsp.reload_config = function() end

---@param message string
---@return Hl_Dispatcher
dsp.layout = function(message) end

---@return Hl_Dispatcher
dsp.no_op = function() end

dsp.group = {}

---@param data { window?: Hl_Window }
---@return Hl_Dispatcher
dsp.group.next = function(data) end

---@param data { window?: Hl_Window }
---@return Hl_Dispatcher
dsp.group.prev = function(data) end

---@param data { window?: Hl_Window }
---@return Hl_Dispatcher
dsp.group.toggle = function(data) end

---@class (private) _Hl_Dsp_Windows
dsp.window = {}

---@param data { window?: Hl_Window }
---@return Hl_Dispatcher
dsp.window.close = function(data) end

---@return Hl_Dispatcher
dsp.window.drag = function() end

---@param data { window?: Hl_Window, action?: "toggle"|"set"|"unset", mode?: "maximized"|"fullscreen", layout_aware?: boolean }
---@return Hl_Dispatcher
dsp.window.fullscreen = function(data) end

---@overload fun(data: { window?: Hl_Window, out_of_group: Hl_Direction|true }): Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, into_or_create_group: Hl_Direction }): Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, into_group: Hl_Direction }): Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, x: number, y: number, relative?: boolean }) : Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, monitor: Hl_Monitor, follow?: boolean }): Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, workspace: Hl_Workspace_Selector, follow?: boolean }): Hl_Dispatcher
---@param data { window?: Hl_Window, direction: Hl_Direction, group_aware?: boolean }
---@return Hl_Dispatcher
dsp.window.move = function(data) end

---@overload fun(): Hl_Dispatcher
---@overload fun(data: { window?: Hl_Window, x: number, y: number, relative?: boolean }): Hl_Dispatcher
---@param data { keep_aspect_ratio?: boolean }
---@return Hl_Dispatcher
dsp.window.resize = function(data) end

dsp.workspace = {}

---@param special_name string
---@return Hl_Dispatcher
dsp.workspace.toggle_special = function(special_name) end

---@class (exact) Hl_Dispatchers : _Hl_Dsp
hl.dsp = {}

-- == Notifications ==========

---@alias Hl_Notif_Type
---| "none"
---| "warn"
---| "info"
---| "hint"
---| "err"
---| "confused"
---| "ok"

---@class Hl_Notif_Params
---@field text?      string
---@field timeout    integer
---@field icon?      Hl_Notif_Type
---@field color?     Hl_Color
---@field font_size? integer

---@class Hl_Notif

hl.notification = {}

---@param notif_params Hl_Notif_Params
---@return Hl_Notif
hl.notification.create = function(notif_params) end

---@return Hl_Notif[]
hl.notification.get = function() end

---@class (exact) Hl_Global : __Hl_Global_Pre
local hl2 = hl

---@generic T
---@param tbl T
local function test(tbl, k, val)
    tbl = val
    return tbl
end

local t = { hey = true }

local t2 = test(t, false)

_G.hl = hl2