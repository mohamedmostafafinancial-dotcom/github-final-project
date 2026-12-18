# Simple Interest Calculator

This command-line calculator tells you how much interest is earned or charged on a starting amount, without compounding.

## Run it

You need Bash and `awk`. In a terminal in this folder, run:

```sh
bash simple-interest.sh 1000 5 2
```

```text
Simple interest: 100.00
```

Pass the principal amount, annual interest rate **as a percentage** (`5` for 5%), and time in years, in that order. Or run `bash simple-interest.sh` without arguments to enter each value when prompted.

## How it works

| Input | Meaning |
| --- | --- |
| `p` | Principal, the starting amount |
| `r` | Annual interest rate, in percent |
| `t` | Time in years |

`Simple interest = p × t × r ÷ 100`

For example, `1,000 × 2 × 5 ÷ 100 = 100`. The output is interest alone, in the same currency as the principal, displayed to two decimal places. Inputs must be non-negative decimal numbers with up to six digits before the decimal point and four after. Use `.` for decimals and omit separators and currency symbols.

This is a learning tool, not a financial calculation service.

## License

See [Apache License 2.0](LICENSE).
