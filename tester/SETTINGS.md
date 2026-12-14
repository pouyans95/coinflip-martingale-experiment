# Strategy Tester settings

These are the settings used for the tests shown in the video. Use them to reproduce the results.

## Tester

| Setting | Value |
|---|---|
| Expert | `CoinFlipEA.ex5` (compiled from `src/CoinFlipEA.mq5`) |
| Symbol | EURUSD |
| Timeframe | H1 |
| Date range | 2026.01.01 – 2026.11.26 |
| Forward | No |
| Delays | 10 ms |
| Modelling | Every tick |
| Initial deposit | 500 USD |
| Leverage | 1:1000 |
| Broker / server | AMarkets-Demo |
| Optimization | Slow complete algorithm |
| Optimization criterion | Balance max |

## Inputs

| Input | Value | Optimized |
|---|---|---|
| `InpSeed` | Start `1`, Step `1`, Stop `1000` | Yes |
| `InpMartingale` | `true` | No |
| `InpLot` | `0.01` | No |
| `InpSLPoints` | `300` | No |
| `InpTPPoints` | `300` | No |

For a single run, untick Optimization and set `InpSeed` to one value. The video uses Seed `826`.
