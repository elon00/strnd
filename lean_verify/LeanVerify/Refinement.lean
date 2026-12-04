import LeanVerify.Correctness
namespace LeanVerify
def strndInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strndMint strndInit 2 (2 * strndUnitCostWei)).isSome = true := by decide
example : strndMint { strndInit with locked := 2 } 1 strndUnitCostWei = none := by decide
example : strndAcceptOwner strndInit 0 = none := by decide
end LeanVerify
