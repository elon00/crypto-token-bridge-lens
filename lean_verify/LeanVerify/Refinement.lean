import LeanVerify.Correctness
namespace LeanVerify
def crypto_token_bridge_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crypto_token_bridge_lensMint crypto_token_bridge_lensInit 2 (2 * crypto_token_bridge_lensUnitCostWei)).isSome = true := by decide
example : crypto_token_bridge_lensMint { crypto_token_bridge_lensInit with locked := 2 } 1 crypto_token_bridge_lensUnitCostWei = none := by decide
example : crypto_token_bridge_lensAcceptOwner crypto_token_bridge_lensInit 0 = none := by decide
end LeanVerify
