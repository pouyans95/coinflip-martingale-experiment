# Results

| File | What it is |
|---|---|
| `optimization_martingale_on.xml` | The Strategy Tester's optimization results for Seeds 1–1000 with martingale on, exported unchanged from MT5 (Optimization Results tab → right-click → Export to XML). Opens in Excel or LibreOffice. |
| `summarize.py` | Reads the XML and prints the counts in `summary.md`. Uses only the Python standard library. |
| `summary.md` | Output of `summarize.py`. |

The test settings are in [`../tester/SETTINGS.md`](../tester/SETTINGS.md).

To regenerate the summary:

```
python summarize.py optimization_martingale_on.xml --seed 826 > summary.md
```

The XML has one row per run (pass). It records only the input that was optimized (`InpSeed`), so the martingale setting and the other inputs come from `tester/SETTINGS.md`. In this export `Pass` is the 0-based pass number, so `Pass` = `InpSeed` − 1.
