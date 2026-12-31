> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/secure-dice-roller/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# Encrypted Dice Roller

This is a simple wearable app that allows users to roll a dice. The app uses **secure random number generation** to
ensure fair and unpredictable dice results.

# Preview

<div>
    <img src="./screenshots/Animation_1.gif" width="24%"/>
    <img src="./screenshots/img_1.png" width="24%"/>
    <img src="./screenshots/img_2.png" width="24%"/>
    <img src="./screenshots/img_3.png" width="24%"/>
</div>

# Use Cases

- Roll a dice with a single tap.
- Display dice result visually in a circle.
- Show rolling animation and status messages.
- Demonstrate secure random number generation on wearables.

# Tech Stack

- **Languages**: ArkTS
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Version 5.1.0.828
- **Libraries**:
    - `@kit.AbilityKit`
    - `@kit.ArkUI`
    - `@kit.CryptoArchitectureKit`
    - `@kit.PerformanceAnalysisKit`

# Directory Structure

```
├── entry/src/main/ets/
│   ├──entryability/
│   │  └──EntryAbility.ets              // Main entry point ability
│   ├──entrybackupability/
│   │  └──EntryBackupAbility.ets        // Backup entry ability
│   ├──pages/
│   │  └──Index.ets                     // App start page
```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

# License

**Encrypted Dice Roller** is distributed under the terms of the MIT License.  
See the [license](/LICENSE) for more information.