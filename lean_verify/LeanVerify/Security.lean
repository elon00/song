import LeanVerify.Invariants
namespace LeanVerify
theorem song_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : songMint st amt val = none := by
  simp [songMint, hLock]

theorem song_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * songUnitCostWei) : songMint st amt val = none := by
  unfold songMint
  simp [Nat.not_le_of_lt hUnder]

theorem song_zero_owner_rejected (st : ContractState) :
    songAcceptOwner st 0 = none := by
  simp [songAcceptOwner]
end LeanVerify
