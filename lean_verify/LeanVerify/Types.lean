-- Grounded in crypto-token-bridge-lens (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crypto_token_bridge_lensUnitCostWei : Nat := 1
def crypto_token_bridge_lensMaxCap : Nat := 10000
def crypto_token_bridge_lensDecimals : Nat := 9
inductive CryptoTokenBridgeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
