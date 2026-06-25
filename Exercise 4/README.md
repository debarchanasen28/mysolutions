# Exercise 4: Employee Management System

Employee records stored in a plain fixed-size **array**, demonstrating raw array
operations: add, search, traverse, delete.

## Project structure

```
Exercise 4/
├── README.md
└── src/
    ├── Employee.java        # employeeId, name, position, salary
    ├── EmployeeManager.java # array store: add / searchById / traverse / deleteById
    └── Main.java            # demo driver
```

## How to run

```
cd src
javac *.java
java Main
```

---

## Step 1 — Understand array representation

### How arrays are represented in memory

An array is a **single contiguous block of memory** holding equal-sized slots
laid out back to back. Because every element is the same size and they sit next
to each other, the address of element *i* is computed directly:

```
address(i) = base_address + (i × element_size)
```

This is why any element can be reached in one step (**random access, O(1)**)
without walking through the others — the CPU just does arithmetic on the index.
In Java, an array of objects (like `Employee[]`) stores the *references* in the
contiguous block, with the objects themselves on the heap; the index arithmetic
still applies to the reference slots.

### Advantages of arrays

- **O(1) random access** by index via the address formula above.
- **Cache-friendly** — contiguous layout means traversals hit sequential memory,
  which the CPU cache and prefetcher handle very efficiently.
- **Low, predictable memory overhead** — no per-element pointers or bookkeeping
  (unlike linked lists).
- **Simple and fast** for fixed-size collections and index-based access.

---

## Step 2 & 3 — Implementation (summary)

`Employee` holds `employeeId`, `name`, `position`, and `salary`.

`EmployeeManager` wraps a fixed `Employee[]` plus a `count` of filled slots:

| Method        | Behaviour                                                      |
|---------------|---------------------------------------------------------------|
| `addEmployee` | Stores at the next free slot; `false` if the array is full.    |
| `searchById`  | Linear scan; returns index or -1.                             |
| `getById`     | Returns the `Employee` or `null`.                             |
| `traverse`    | Visits and prints every record in order.                      |
| `deleteById`  | Removes by id and **shifts later elements left** to stay contiguous. |

---

## Step 4 — Analysis

### Time complexity per operation

| Operation | Complexity | Why |
|-----------|------------|-----|
| Add (at end) | O(1)    | Write to the next free slot, increment count. |
| Search    | O(n)       | No ordering, so scan element by element. |
| Traverse  | O(n)       | Must visit every element once. |
| Delete    | O(n)       | O(n) to find it, then O(n) to shift the tail left. |
| Access by index | O(1) | Direct address arithmetic. |

### Limitations of arrays, and when to use them

**Limitations:**

- **Fixed size.** A plain array's capacity is set at creation. Growing it means
  allocating a new, larger array and copying everything over (O(n)). Our
  `addEmployee` returns `false` when full to show this.
- **Costly insert/delete in the middle.** Keeping elements contiguous forces
  shifting, so these are O(n).
- **Slow search when unsorted** — O(n); arrays have no built-in key lookup.
- **Wasted or insufficient space** — you must guess capacity up front; too big
  wastes memory, too small overflows.

**When to use them:** arrays are ideal when the size is known and roughly fixed,
when you mostly **access by index** or **traverse**, and when you want minimal
memory overhead and cache-friendly performance. When the collection grows and
shrinks a lot, prefer a **dynamic array** (`ArrayList`) which amortises growth to
O(1); when you need fast key lookup, a **HashMap** gives O(1) search; when you
insert/delete at the ends frequently, a **LinkedList** or deque avoids shifting.
