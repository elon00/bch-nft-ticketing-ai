import LeanVerify.Transitions
namespace LeanVerify
def bch_nft_ticketing_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_nft_ticketing_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
