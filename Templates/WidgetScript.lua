-- WidgetScript.lua, a complete script template for a widget.
-- The first line is required: it declares the script and names the C++ class it is written for.
-- The file runs once for every widget the script is given to, when the widget initializes, and each run has its own
-- This and its own local variables. The script lives until the widget is garbage collected.
-- Every hook below is optional. A hook replaces the implementation closer to the start of the chain; call Super to
-- keep that implementation running.

local This, Super = WidgetScript(UGUserWidget) {}

---Runs once, right after the scripts are created. Build the widget's tree and fill its BindWidget fields here, and
---bind tooltips, which the engine reads when it first builds the widget.
--function This.BuildWidgetTree()
--    Super.BuildWidgetTree()
--end

---Runs once, after the tree is built.
--function This.OnInitialized()
--    Super.OnInitialized()
--end

---Runs every time the widget is added to the screen.
--function This.Construct()
--    Super.Construct()
--end

---Runs every frame while the widget is on the screen, which costs time on every frame: prefer delegates and timers.
--function This.Tick(MyGeometry, InDeltaTime)
--    Super.Tick(MyGeometry, InDeltaTime)
--end

---Runs every time the widget is removed from the screen.
--function This.Destruct()
--    Super.Destruct()
--end