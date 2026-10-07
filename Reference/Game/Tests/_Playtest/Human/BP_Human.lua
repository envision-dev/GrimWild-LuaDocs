---@meta
---@class BP_Human_C : UWorldObject
---@field public Sprite_Body integer
---@field public Sprite_Head integer
---@field public Sprite_Face integer
---@field public Sprite_Mouth integer
---@field public Eye_Left integer
---@field public Eye_Right integer
---@field public MyLocation FVector2D
---@field public Sprite_Optional_Hair integer
---@field public Sprite_Optional_Beard integer
---@field public HairColor FLinearColor
---@field public SkinColor FLinearColor
BP_Human_C = {}

---Called after the object is fully initialized. Children (copied from template) have already begun play. Fires from leaves to root.
function BP_Human_C:BeginPlay() end

BP_Human_C["ConstructBody+Head"] = function(self) end

function BP_Human_C:ConstructFace() end

function BP_Human_C:ConstructHair() end

function BP_Human_C:ConstructSprites() end

function BP_Human_C:CustomBeginPlay() end

function BP_Human_C:GenerateProps() end

