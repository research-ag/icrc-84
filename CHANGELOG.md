# Icrc-84 changelog

## Unreleased

- Fix `toPrincipal`: return `null` instead of trapping if the length byte is 30 or 31
- Update required `moc` version from `1.4.0` to `1.6.0`, which `core` `2.6.2` requires
- Spec: use the same type names as the did file, fix a link
- Spec: define what an error means for the tokens and the credit of the user, and what to do if the outcome is unknown
- Spec: `icrc84_deposit` credits `amount`, charges the `allowance_fee` on top and compares `expected_fee` with it
- Spec: the `from` account of `icrc84_deposit` must be external to the service
- Spec: define the behaviour for the anonymous principal, deposits not greater than the fee and invalid `from` subaccounts
- Spec: advise against removing tokens in which users have credit, recommend an ICRC-10 entry
- README: add installation, remove dfx

## 0.2.0

- Bump `core` dependency from `2.5.0` to `2.6.2`
- Replace deprecated `Nat8.fromNat` and `Blob.fromArray` calls
- Migrate example to moc 2.0.0
- Change license in `mops.toml` from `Apache-2.0` to `MIT`, matching `LICENSE`

## 0.1.4

- Update required `moc` version from `1.6.0` to `1.4.0`

## 0.1.3

- Update required `moc` version from `1.0.0` to `1.6.0`

## 0.1.2

- Bump core dependency to 2.5.0
- Add doc strings

## 0.1.1

- Switch from base to core 2.0.0

## 0.1.0

- Include Motoko type and actor definitions
- Update documentation

## 0.0.3

- Add spec
- Add did file

## 0.0.2 (failed update)

## 0.0.1

- Initial version
