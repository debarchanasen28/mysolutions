# Exercise 7: Financial Forecasting

A forecasting tool that predicts future values from a present value and a growth
rate, using a **recursive** algorithm (plus a memoized and an iterative version).

## Project structure

```
Exercise 7/
├── README.md
└── src/
    ├── Forecaster.java  # futureValueRecursive / Memoized / Iterative
    └── Main.java        # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand recursion

**Recursion** is when a method solves a problem by calling itself on a smaller
version of the same problem, until it reaches a **base case** that can be answered
directly. Every recursive solution needs two things:

1. a **base case** that stops the recursion (here: year 0 = the present value), and
2. a **recursive case** that moves toward the base case (here: year *n* depends on
   year *n−1*).

Recursion simplifies problems that are **naturally self-similar** — where the
answer for *n* is defined in terms of the answer for *n−1* (or smaller). Compound
growth fits perfectly: the value next year is just this year's value times the
growth factor. Writing it recursively mirrors the math directly and avoids manual
loop bookkeeping:

```
FV(0) = presentValue
FV(n) = FV(n-1) × (1 + growthRate)
```

---

## Step 2 & 3 — Implementation (summary)

`Forecaster` is built from a `presentValue` and a `growthRate` and offers three
ways to compute the value after *n* periods:

- **`futureValueRecursive(n)`** — the direct recursive definition above.
- **`futureValueMemoized(n)`** — recursion plus a cache (`HashMap`) so each year's
  value is computed only once.
- **`futureValueIterative(n)`** — the same recurrence as a loop (O(1) space, no
  call-stack limit).

`Main` prints the forecast for years 0–10 with all three methods (they agree) and
also estimates an average growth rate from a past data series.

---

## Step 4 — Analysis

### Time complexity of the recursive algorithm

This recurrence is **linear (single-branch)**: `FV(n)` makes exactly one
recursive call, `FV(n−1)`. So computing `FV(n)` once is:

- **Time: O(n)** — n calls, each O(1) work.
- **Space: O(n)** — the call stack holds n frames until the base case returns.

That O(n) stack depth is the catch: for very large n the naive recursion risks a
**stack overflow**, and recomputing the whole chain for every separate query (as
the demo loop does for each year) repeats work.

> Note: a **multi-branch** recurrence (like a naive Fibonacci `f(n)=f(n-1)+f(n-2)`)
> would be **O(2ⁿ)** — exponential — because it re-solves the same sub-problems
> over and over. That is the classic case where the optimisations below are
> essential.

### How to optimise the recursive solution

- **Memoization (top-down):** cache each sub-result the first time it's computed
  and reuse it, so no sub-problem is solved twice. This collapses a repeated or
  exponential workload to O(n) and is what `futureValueMemoized` does. Most
  valuable when the same years are queried repeatedly or the recurrence branches.
- **Convert to iteration (bottom-up):** replace the recursion with a loop, as in
  `futureValueIterative`. Same O(n) time but **O(1) space** and **no stack-overflow
  risk** — the safest choice for large n.
- **Closed-form formula:** for this particular model the whole forecast is just
  `FV(n) = presentValue × (1 + growthRate)ⁿ`, computable in O(log n) with fast
  exponentiation (or O(1) with `Math.pow`). When a closed form exists, it beats
  any recursion.
- **Tail-recursion / accumulator style** can also keep the stack flat, though Java
  does not guarantee tail-call optimisation, so iteration is preferred there.
