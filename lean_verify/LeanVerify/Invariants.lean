import LeanVerify.Transitions
namespace LeanVerify
def jarsol_web4_automatonWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= jarsol_web4_automatonQuotaCap
end LeanVerify
