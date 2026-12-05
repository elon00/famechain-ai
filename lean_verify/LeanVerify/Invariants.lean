import LeanVerify.Transitions
namespace LeanVerify
def famechain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= famechain_aiQuotaCap
end LeanVerify
