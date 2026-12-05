import LeanVerify.Invariants
namespace LeanVerify
theorem crypto_token_bridge_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crypto_token_bridge_lensMint st amt val = none := by
  simp [crypto_token_bridge_lensMint, hLock]

theorem crypto_token_bridge_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crypto_token_bridge_lensUnitCostWei) : crypto_token_bridge_lensMint st amt val = none := by
  unfold crypto_token_bridge_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypto_token_bridge_lens_zero_owner_rejected (st : ContractState) :
    crypto_token_bridge_lensAcceptOwner st 0 = none := by
  simp [crypto_token_bridge_lensAcceptOwner]
end LeanVerify
