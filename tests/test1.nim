import std/unittest

import cstruct2namedtuple

template testIfDEF(sym; pre; body) =
  pre
  test astToStr(sym):
    when not defined(sym): skip()
    else: body

testIfDef posix:
  import std/posix
  cstructGenNamedTuple Passwd
do:
  let c = getpwnam"root"
  var n: struct_passwd
  c.toPyNim n
  check n[0] == "root"

testIfDEF c:
  type testc{.pure.} = object
    i: cint
    f: cdouble
  cstructGenNamedTuple testc
do:
  var n = struct_testc()
  check n.i == n[0]



