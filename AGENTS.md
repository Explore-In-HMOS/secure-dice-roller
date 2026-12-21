# Encrypted Dice Roller

HarmonyOS smart watch app with one screen: tap the button, wait 300 ms, and see a number from 1 to 6 in a circle. The number comes from the secure random generator of Crypto Architecture Kit instead of `Math.random`. No data is encrypted, despite the README title. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 5.1.0(18), target and compatible (`build-profile.json5`); `modelVersion` 5.1.0 |
| Kits | Crypto Architecture Kit (`cryptoFramework.createRandom`, `generateRandomSync`) |
| Permissions | None |
| Bundle | `com.hmosdemos.wearable.secure_dice_roller` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Whole app: `generateSecureRandomNumber(min, max)`, `rollDice()`, UI |
| `entry/src/main/ets/entryability/EntryAbility.ets` | Loads `pages/Index` |
| `entry/src/main/resources/base/element/` | App name and colors |

## How the roll works

- One random byte is mapped with `min + byte % range`. 256 is not a multiple of 6, so 1 to 4 come up slightly more often than 5 and 6. For a fair die, reject bytes of 252 and above and draw again.
- One byte covers at most 256 different values; use more bytes for larger ranges.
- `isRolling` blocks a second tap during the delay. Reset it on every exit path if you add code that can throw.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Use `cryptoFramework` for random numbers here, not `Math.random`: that is the point of the sample.
- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
