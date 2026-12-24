module Test.Main where

import Prelude

import Data.Lazy (defer, force)
import Effect (Effect)
import Effect.Ref as Ref
import Effect.Unsafe (unsafePerformEffect)
import Test.Assert (assertEqual)

main :: Effect Unit
main = do
  calls <- Ref.new 0
  let
    lz = defer \_ -> unsafePerformEffect do
      Ref.modify_ (_ + 1) calls
      pure 42
  assertEqual { actual: force lz, expected: 42 }
  assertEqual { actual: force lz, expected: 42 }
  assertEqual { actual: force lz, expected: 42 }
  n <- Ref.read calls
  assertEqual { actual: n, expected: 1 }
