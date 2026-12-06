import LeanVerify.Correctness
namespace LeanVerify
def tensorx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tensorx_gateMint tensorx_gateInit 2 (2 * tensorx_gateUnitCostWei)).isSome = true := by decide
example : tensorx_gateMint { tensorx_gateInit with locked := 2 } 1 tensorx_gateUnitCostWei = none := by decide
example : tensorx_gateAcceptOwner tensorx_gateInit 0 = none := by decide
end LeanVerify
