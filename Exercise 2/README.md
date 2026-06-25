# Exercise 2: E-commerce Platform Search Function

Fast product search for an e-commerce platform, comparing linear and binary search.

## Project structure

```
Exercise 2/
├── README.md
└── src/
    ├── Product.java        # productId, productName, category
    ├── ProductSearch.java  # linearSearch + binarySearch
    └── Main.java           # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand asymptotic notation

### Big O notation

Big O describes how an algorithm's running time (or memory) grows as the input
size *n* grows, ignoring constants and lower-order terms. It answers "how does
this scale?" rather than "how many milliseconds?". O(1) means the cost is
constant regardless of size; O(log n) grows very slowly; O(n) grows in step with
the input; O(n²) grows much faster.

Big O matters because it lets us compare algorithms independently of hardware,
language, or data. An O(log n) search will eventually beat an O(n) search on a
large enough catalog no matter how fast the machine is — and an e-commerce
catalog is exactly the kind of large, growing dataset where that gap dominates.

### Best, average, and worst case for search

- **Best case** — the fewest steps possible. Linear search: the target is the
  first element, O(1). Binary search: the target is the middle element, O(1).
- **Average case** — the typical number of steps over random inputs. Linear
  search checks about half the array, O(n). Binary search halves the range each
  step, O(log n).
- **Worst case** — the most steps possible. Linear search: target is last or
  absent, O(n). Binary search: range narrows to one element, O(log n).

---

## Step 3 — Implementation (summary)

`Product` holds `productId`, `productName`, and `category`.

`ProductSearch` provides two static methods, both keyed on `productId`:

- **`linearSearch(Product[], id)`** — scans element by element; works on any
  array, sorted or not; returns the index or -1.
- **`binarySearch(Product[], id)`** — requires the array **sorted by id**;
  repeatedly compares the middle element and discards half the range; returns
  the index or -1.

`Main` runs linear search on the unsorted array, then sorts a copy by id and runs
binary search, showing both a hit and a miss for each.

---

## Step 4 — Analysis

### Time complexity comparison

| Aspect          | Linear search | Binary search        |
|-----------------|---------------|----------------------|
| Best case       | O(1)          | O(1)                 |
| Average case    | O(n)          | O(log n)             |
| Worst case      | O(n)          | O(log n)             |
| Data must be sorted? | No       | **Yes**              |
| Space           | O(1)          | O(1) (iterative)     |

For perspective, searching 1,000,000 products takes up to 1,000,000 comparisons
with linear search but only about 20 with binary search (log₂ 1,000,000 ≈ 20).

### Which is more suitable, and why

**Binary search** is the better fit for the platform's core lookup, because the
catalog is large and lookups are frequent, and O(log n) scales far better than
O(n). The one requirement is that the data is **sorted by the search key**.

The trade-off is the sort. Sorting costs O(n log n), so binary search pays off
when the data is searched many times between changes — which is the normal
e-commerce pattern (catalog is read constantly, updated occasionally). In
practice you keep the products in a structure that stays sorted (or index them),
so you sort once and search cheaply forever after.

**Linear search** is still preferable when the dataset is small, when it changes
on every query (so keeping it sorted is not worth it), or when you must search by
an unsorted/unindexed attribute. For attribute lookups at scale (by name or
category), the real production answer is usually a **hash index** for exact
matches (O(1)) or a dedicated search engine for text — but between the two
algorithms in this exercise, binary search wins for the platform.
