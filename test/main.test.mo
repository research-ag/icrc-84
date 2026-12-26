import Array "mo:core/Array";
import Blob "mo:core/Blob";
import Principal "mo:core/Principal";

import ICRC84 "../src"

do {
  let p = Principal.fromText("gjcgk-x4xlt-6dzvd-q3mrr-pvgj5-5bjoe-beege-n4b7d-7hna5-pa5uq-5qe");
  let b : Blob = "\00\00\1d\97\5c\fc\3c\d4\70\db\23\17\d4\c9\ef\42\97\10\24\21\88\de\07\e3\f9\da\0e\bc\1d\a4\3b\02";
  assert ICRC84.toSubaccount(p) == b;
  assert ICRC84.toPrincipal(b) == ?p;
};

do {
  let p = Principal.fromText("2vxsx-fae");
  let b : Blob = "\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\04";
  assert ICRC84.toSubaccount(p) == b;
  assert ICRC84.toPrincipal(b) == ?p;
};

// Subaccounts that do not contain a principal
do {
  // `zeros` zero bytes, the length byte, then `payload` other bytes
  func subaccount(zeros : Nat, length : Nat8, payload : Nat) : Blob = Array.tabulate<Nat8>(
    zeros + 1 + payload,
    func(i) = if (i < zeros) 0 else if (i == zeros) length else 7,
  ).toBlob();

  // the longest principal
  assert ICRC84.toPrincipal(subaccount(2, 29, 29)) != null;
  // too long for a principal
  assert ICRC84.toPrincipal(subaccount(1, 30, 30)) == null;
  assert ICRC84.toPrincipal(subaccount(0, 31, 31)) == null;
  // the length does not match the position
  assert ICRC84.toPrincipal(subaccount(2, 28, 29)) == null;
  assert ICRC84.toPrincipal(subaccount(3, 29, 28)) == null;
  assert ICRC84.toPrincipal(subaccount(0, 255, 31)) == null;
  assert ICRC84.toPrincipal(subaccount(31, 1, 0)) == null;
};

// The management canister has an empty principal, which gives the default subaccount
do {
  let b = ICRC84.toSubaccount(Principal.fromText("aaaaa-aa"));
  assert b == Array.repeat<Nat8>(0, 32).toBlob();
  assert ICRC84.toPrincipal(b) == null;
};
