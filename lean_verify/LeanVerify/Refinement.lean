import LeanVerify.Correctness
namespace LeanVerify
def myanmar_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (myanmar_sovereign_aiExecute myanmar_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : myanmar_sovereign_aiExecute myanmar_sovereign_aiInitNode 101 5 false = none := by decide
example : myanmar_sovereign_aiExecute { myanmar_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
