import LeanVerify.Correctness
namespace LeanVerify
def songInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (songMint songInit 2 (2 * songUnitCostWei)).isSome = true := by decide
example : songMint { songInit with locked := 2 } 1 songUnitCostWei = none := by decide
example : songAcceptOwner songInit 0 = none := by decide
end LeanVerify
