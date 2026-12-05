import LeanVerify.Invariants
namespace LeanVerify
theorem elon00_github_io_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elon00_github_ioMint st amt val = none := by
  simp [elon00_github_ioMint, hLock]

theorem elon00_github_io_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elon00_github_ioUnitCostWei) : elon00_github_ioMint st amt val = none := by
  unfold elon00_github_ioMint
  simp [Nat.not_le_of_lt hUnder]

theorem elon00_github_io_zero_owner_rejected (st : ContractState) :
    elon00_github_ioAcceptOwner st 0 = none := by
  simp [elon00_github_ioAcceptOwner]
end LeanVerify
