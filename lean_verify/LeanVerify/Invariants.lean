import LeanVerify.Transitions
namespace LeanVerify
def myanmar_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= myanmar_sovereign_aiQuotaCap
end LeanVerify
