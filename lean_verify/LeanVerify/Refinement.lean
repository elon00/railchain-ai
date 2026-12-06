import LeanVerify.Correctness
namespace LeanVerify
def railchain_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (railchain_aiExecute railchain_aiInitNode 101 5 true).isSome = true := by decide
example : railchain_aiExecute railchain_aiInitNode 101 5 false = none := by decide
example : railchain_aiExecute { railchain_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
