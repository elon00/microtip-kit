import LeanVerify.Correctness
namespace LeanVerify
def microtip_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (microtip_kitMint microtip_kitInit 2 (2 * microtip_kitUnitCostWei)).isSome = true := by decide
example : microtip_kitMint { microtip_kitInit with locked := 2 } 1 microtip_kitUnitCostWei = none := by decide
example : microtip_kitAcceptOwner microtip_kitInit 0 = none := by decide
end LeanVerify
