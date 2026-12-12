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
  check n.pw_name == "root"

testIfDEF c:
  type testc{.pure.} = object
    i: cint
    f: cdouble
  cstructGenNamedTuple testc
do:
  var n = struct_testc(i: cint(3))
  check n.i == n[0]



