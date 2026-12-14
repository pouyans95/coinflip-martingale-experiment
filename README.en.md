# CoinFlipEA: how easy it is to make a profitable-looking chart

[فارسی](README.md)

A MetaTrader 5 Expert Advisor that picks the direction of every trade with a coin flip. It was built for a video to show that a nice backtest chart, on its own, proves nothing.

> **Read this first**
>
> - This is **not a trading strategy** and not financial advice. It is an educational experiment.
> - The direction of every trade is **completely random**.
> - Martingale increases risk sharply. A smooth equity curve can hide a deep drawdown, and runs can end in a margin call.
> - If someone sells you a "profitable robot" with a chart like this, you now know what can be behind it.

## The video

TODO: link will be added after the video is published.

## What the EA does

- The direction of every trade (Buy or Sell) is chosen by a **coin flip**. There is no analysis, indicator or signal.
- The coin flips come from a deterministic pseudo-random generator (Xorshift32) started from a **Seed**. The same Seed always gives the same Buy/Sell sequence.
- Only one position is open at a time. Each trade has a fixed stop loss and take profit in points.
- When a position closes, the EA flips again and opens the next one.
- **Martingale is optional.** When it is on, the lot doubles after a trade that closes with a loss (profit + swap + commission below zero), and goes back to the base lot after any other trade.
- If there isn't enough free margin for the next lot, or the lot is above the broker's maximum, the EA stops trading. It never "refills" the account.

## Inputs

| Input | Default in code | Description |
|---|---|---|
| `InpSeed` | `1` | Starting point of the coin-flip sequence |
| `InpMartingale` | `true` | Turn martingale on or off |
| `InpLot` | `0.01` | Base lot |
| `InpSLPoints` | `300` | Stop loss, in points |
| `InpTPPoints` | `300` | Take profit, in points |

The values used in the video are in [`tester/SETTINGS.md`](tester/SETTINGS.md).

## How to reproduce

1. Copy `src/CoinFlipEA.mq5` to your `MQL5/Experts/` folder and compile it in MetaEditor (F7).
2. Open the Strategy Tester and use the settings from [`tester/SETTINGS.md`](tester/SETTINGS.md).
3. **Single run:** set `InpSeed` (the video uses `826`) and start the test.
4. **1000 runs:**
   - Set Optimization to **Slow complete algorithm**.
   - In the Inputs tab, tick `InpSeed` and set Start `1`, Step `1`, Stop `1000`. Leave the other inputs unticked, with the values from [`tester/SETTINGS.md`](tester/SETTINGS.md).
   - Don't use **Fast genetic based algorithm**. The genetic algorithm searches for "good" Seeds, which is exactly the cherry-picking the video warns about.

> Results depend on the broker's historical data, spread and commission, so another broker can give different numbers. The same Seed on the same data always gives the same Buy/Sell sequence.

## Results

Of the 1000 runs (Seeds 1–1000, martingale on), 240 ended in profit and 760 in a loss. 332 ended with a final balance at or below zero. Seed `826`, the one shown in the video, ranked 151st by profit, and no run had a lower equity drawdown.

Details, and how they were counted: [`results/summary.md`](results/summary.md).

## Questions to ask when you see a profitable chart

- How many tests was this one picked from?
- Does it hold up in other time periods and market conditions?
- What was the maximum drawdown?
- How did the lot size change during the run?

## License and author

[MIT](LICENSE). Made by Pouyan Samimi, [pouyansamimi.com](https://pouyansamimi.com).
