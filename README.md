[![mops](https://oknww-riaaa-aaaam-qaf6a-cai.raw.ic0.app/badge/mops/icrc-84)](https://mops.one/icrc-84)
[![documentation](https://oknww-riaaa-aaaam-qaf6a-cai.raw.ic0.app/badge/documentation/icrc-84)](https://mops.one/icrc-84/docs)

# ICRC-84

ICRC standard for deposits and withdrawals from financial services

## Standard Spec

The specification can be found [here](https://github.com/research-ag/icrc-84/blob/main/icrc-84.md)

## Installation

You need [mops](https://mops.one). In your project directory run:

```bash
mops add icrc-84

```

In the Motoko source file import the package as:

```motoko
import ICRC84 "mo:icrc-84";

```

## Implementation

The module currently contains:

### Conversion functions

The functions to embed a Principal into an ICRC-1 subaccount (32 bytes) and to get it back are:

- `toSubaccount : Principal -> Subaccount`
- `toPrincipal : Subaccount -> ?Principal`, returns `null` if the subaccount does not contain a principal

### Argument and return types

- `TokenInfo`
- `NotifyArgs` and `NotifyResponse`
- `DepositArgs` and `DepositResponse`
- `WithdrawArgs` and `WithdrawResponse`

### ICRC84 actor type definition

The type `ICRC84` can be used as actor type on the caller side effortlessly.

To declare actor type with ICRC84 and custom functions, you can use:

```motoko
import ICRC84 "mo:icrc-84";

let canister : (
  ICRC84.ICRC84 and actor {
    custom_func : shared () -> async ();
  }
) = actor ("<canister id>" : Text);

```

### Examples

The [example](https://github.com/research-ag/icrc-84/blob/main/example/actor.mo) shows how to check at compile time that an actor implements the standard. Build it with [icp-cli](https://github.com/dfinity/icp-cli):

```bash
cd example
mops install
icp build

```

## License

This project is licensed under the MIT License.
