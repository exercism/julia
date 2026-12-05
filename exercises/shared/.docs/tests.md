# Running tests

To run the tests, run this command from within the exercise directory:

```bash
$ julia runtests.jl
```

To run on multiple threads (necessary for Parallel Letter Frequency, optional for other exercises), run:

```bash
julia -t auto runtests.jl
```

The `auto` form will use all cores on your computer.
