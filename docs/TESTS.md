# Running the tests

Place yourself in the directory where the exercise has been fetched and run:

```bash
julia runtests.jl
```

To run on multiple threads (necessary for Parallel Letter Frequency, optional for other exercises), run:

```bash
julia -t auto runtests.jl
```

The auto form will use all cores on your computer.
