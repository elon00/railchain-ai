import LeanVerify.Transitions
namespace LeanVerify
def railchain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= railchain_aiQuotaCap
end LeanVerify
