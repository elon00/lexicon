import LeanVerify.Invariants
namespace LeanVerify
theorem lexicon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lexiconMint st amt val = none := by
  simp [lexiconMint, hLock]

theorem lexicon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lexiconUnitCostWei) : lexiconMint st amt val = none := by
  unfold lexiconMint
  simp [Nat.not_le_of_lt hUnder]

theorem lexicon_zero_owner_rejected (st : ContractState) :
    lexiconAcceptOwner st 0 = none := by
  simp [lexiconAcceptOwner]
end LeanVerify
