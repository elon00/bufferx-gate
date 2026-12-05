import LeanVerify.Correctness
namespace LeanVerify
def bufferx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bufferx_gateMint bufferx_gateInit 2 (2 * bufferx_gateUnitCostWei)).isSome = true := by decide
example : bufferx_gateMint { bufferx_gateInit with locked := 2 } 1 bufferx_gateUnitCostWei = none := by decide
example : bufferx_gateAcceptOwner bufferx_gateInit 0 = none := by decide
end LeanVerify
