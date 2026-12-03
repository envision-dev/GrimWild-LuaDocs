---@meta
---@class UKismetMaterialLibrary : UBlueprintFunctionLibrary
UKismetMaterialLibrary = {}

---Creates a Dynamic Material Instance which you can modify during gameplay.
---@param Parent UMaterialInterface
---@param OptionalName? string @[default: None]
---@param CreationFlags? EMIDCreationFlags @[default: None]
---@return UMaterialInstanceDynamic
function UKismetMaterialLibrary.CreateDynamicMaterialInstance(Parent, OptionalName, CreationFlags) end

---Gets a scalar parameter value from the material collection instance. Logs if ParameterName is invalid.
---@param Collection UMaterialParameterCollection
---@param ParameterName string
---@return number
function UKismetMaterialLibrary.GetScalarParameterValue(Collection, ParameterName) end

---Gets a vector parameter value from the material collection instance. Logs if ParameterName is invalid.
---@param Collection UMaterialParameterCollection
---@param ParameterName string
---@return FLinearColor
function UKismetMaterialLibrary.GetVectorParameterValue(Collection, ParameterName) end

---Sets a scalar parameter value on the material collection instance. Logs if ParameterName is invalid.
---@param Collection UMaterialParameterCollection
---@param ParameterName string
---@param ParameterValue number
function UKismetMaterialLibrary.SetScalarParameterValue(Collection, ParameterName, ParameterValue) end

---Sets a vector parameter value on the material collection instance. Logs if ParameterName is invalid.
---@param Collection UMaterialParameterCollection
---@param ParameterName string
---@param ParameterValue FLinearColor
function UKismetMaterialLibrary.SetVectorParameterValue(Collection, ParameterName, ParameterValue) end

