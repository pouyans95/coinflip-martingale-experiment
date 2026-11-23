# Strategy Tester settings

These are the settings used for the tests shown in the video. Use them to reproduce the results.

## Tester

| Setting | Value |
|---|---|
| Expert | `CoinFlipEA.ex5` (compiled from `src/CoinFlipEA.mq5`) |
| Symbol | TODO |
| Timeframe | TODO |
| Date range | TODO |
| Tick model ("Modelling") | TODO |
| Initial deposit | TODO |
| Account currency | TODO |
| Leverage | TODO |
| Spread | TODO |
| Commission | TODO |
| Broker / server | TODO (optional) |
| Optimization | TODO (should be "Slow complete algorithm", not genetic) |

## Inputs

| Input | Value |
|---|---|
| `InpSeed` | TODO: optimized from ? to ?, step ? (expected 1 → 1000, step 1) |
| `InpMartingale` | TODO: which runs used `true`, which used `false` |
| `InpLot` | TODO |
| `InpSLPoints` | TODO |
| `InpTPPoints` | TODO |

The `.set` file with these inputs will be at `tester/CoinFlipEA_optimization.set` (TODO: not added yet).
