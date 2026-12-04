import LeanVerify.Invariants
namespace LeanVerify
theorem voltax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltaxMint st amt val = none := by
  simp [voltaxMint, hLock]

theorem voltax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltaxUnitCostWei) : voltaxMint st amt val = none := by
  unfold voltaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltax_zero_owner_rejected (st : ContractState) :
    voltaxAcceptOwner st 0 = none := by
  simp [voltaxAcceptOwner]
end LeanVerify
