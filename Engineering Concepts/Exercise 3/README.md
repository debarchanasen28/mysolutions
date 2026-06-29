# Exercise 3: Sorting Customer Orders

Sort customer orders by `totalPrice` to prioritise high-value orders, comparing
Bubble Sort and Quick Sort.

## Project structure

```
Exercise 3/
├── README.md
└── src/
    ├── Order.java        # orderId, customerName, totalPrice
    ├── OrderSorter.java  # bubbleSort + quickSort
    └── Main.java         # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand sorting algorithms

- **Bubble Sort** — repeatedly walks the list, swapping adjacent elements that
  are out of order; the largest "bubbles" to the end each pass. Simple but slow:
  O(n²). Easy to understand, fine only for tiny or nearly-sorted data (with an
  early-exit it hits O(n) when already sorted). Stable.

- **Insertion Sort** — builds the sorted list one element at a time, inserting
  each new element into its correct position among those already sorted. O(n²)
  worst case but very fast (near O(n)) on small or nearly-sorted data; stable.
  It's what many libraries fall back to for small subarrays.

- **Quick Sort** — divide and conquer: pick a pivot, partition the array so
  smaller elements go left and larger go right, then recurse on each side.
  Average O(n log n), in-place, and fast in practice due to good cache behaviour.
  Worst case O(n²) (bad pivots), avoided with randomised/median pivots. Not
  stable.

- **Merge Sort** — divide and conquer: split the array in half, sort each half
  recursively, then merge the two sorted halves. Guaranteed O(n log n) in all
  cases and stable, but needs O(n) extra memory for the merge. Preferred when
  worst-case guarantees or stability matter.

---

## Step 2 & 3 — Implementation (summary)

`Order` holds `orderId`, `customerName`, and `totalPrice`.

`OrderSorter` provides two static methods that sort an `Order[]` ascending by
`totalPrice`:

- **`bubbleSort`** — nested loops with adjacent swaps, plus an early-exit flag so
  an already-sorted array costs O(n).
- **`quickSort`** — recursive, last-element pivot, in-place partition (Lomuto
  scheme).

`Main` clones the same input for each algorithm and prints the results (one pair
of orders shares a price to illustrate ordering).

> To prioritise **high-value** orders, either reverse the comparison operator or
> reverse the sorted array — the algorithms are otherwise unchanged.

---

## Step 4 — Analysis

### Time & space complexity

| Algorithm   | Best       | Average    | Worst   | Space   | Stable |
|-------------|------------|------------|---------|---------|--------|
| Bubble Sort | O(n)*      | O(n²)      | O(n²)   | O(1)    | Yes    |
| Quick Sort  | O(n log n) | O(n log n) | O(n²)   | O(log n)** | No  |

\* with the early-exit optimisation, on already-sorted data.
\*\* recursion stack depth.

For scale: sorting 10,000 orders is on the order of ~10⁸ operations for Bubble
Sort versus ~10⁵ for Quick Sort — roughly a thous-fold difference.

### Why Quick Sort is generally preferred over Bubble Sort

Quick Sort runs in O(n log n) on average while Bubble Sort is O(n²), so the gap
widens dramatically as the order count grows — exactly the situation on an
e-commerce platform. Quick Sort also moves elements in large jumps across
partitions rather than swapping only neighbours, so it does far fewer total
operations, and it sorts in place with good cache locality, which makes it fast
in practice.

Bubble Sort's only edges are simplicity and its near-O(n) behaviour on
already-sorted input; for any realistic, growing order volume Quick Sort is the
clear choice. The one caveat is Quick Sort's O(n²) worst case from poor pivots,
which is avoided in practice with randomised or median-of-three pivot selection.
If a guaranteed O(n log n) worst case or a stable sort is required, Merge Sort
(or a hybrid like Java's `Arrays.sort`) is the production answer.
