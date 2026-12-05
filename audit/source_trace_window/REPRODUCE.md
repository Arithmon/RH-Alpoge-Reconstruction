# Reproduce the seven companion checks

Use Linux, on a Linux filesystem. Install Git, curl, CA certificates, zstd, GNU time, Python 3, and [Elan](https://github.com/leanprover/elan). The toolchain is `leanprover/lean4:v4.33.1` and the pinned Mathlib commit is `0df444a360eaa60ab8c11dca51a86af692955474`.

The saved heavy runs reached about 60 GB of resident memory. The original instructions use one heavy job at a time on a machine with 128 GB of RAM and at least 150 GB of disk free. The script checks `vm.max_map_count >= 300000`. Check `/sys/fs/cgroup/memory.max` for the effective container limit when applicable. Stop if the host runs out of memory. No GPU is needed.

From the root of a checkout of this PR, run:

```bash
bash audit/source_trace_window/reproduce.sh "$PWD/source-trace-reproduction"
```

In PowerShell, open a WSL Linux shell first and run the Bash command from a copy of the checkout on the Linux filesystem. Provide a Linux work directory on that filesystem. This is a heavy run.

The script uses the following inputs and checks:

1. It checks out [the community cache wrapper](https://github.com/homeowmorphism/riemann-hypothesis-original) at `dfb571ff830b527224f1af09b00c7cccfc3b7ab3`. The `src` tree matches the as-published archive at `40e56bab026552e089d7afcfeff08d2defb9c005` with the sole addition of `src/Challenge.lean`. It makes this check using the two tree hashes in the [archive identity receipt](receipts/archive-source-identity.json).
2. It materializes the Git revisions in the pinned Lake manifest, runs `lake exe cache get` and checks `lake build --no-build` for `All targets up-to-date`. If a cache fetch fails, the original instructions allow up to three attempts at the fetch. Preserve the logs and investigate any remaining stale target before proceeding. Keep the manifest pins in place.
3. It verifies the submitted and instrumented source hashes, then compiles the instrumented copies in order: RetainedCore, SelectedHyps, LiveProducer, Export, Concrete, NativeWindowNine and SourceTrace. The saved environment uses the pinned Lake environment, the compiler options in the script and a separate output object for each module. The script runs the seven jobs sequentially with four Lean threads per compile.
4. The instrumented files print the axioms of the declarations listed in [source-bindings.json](instrumented/source-bindings.json). The script requires a line for every listed declaration and checks that the axioms are drawn from `propext`, `Classical.choice` and `Quot.sound`.
5. The script runs stock `lake env leanchecker -v NativeFamily.<module>` on each of the seven resulting objects, with one thread per replay. Compiler logs, replay logs, time and exit-code files, and fresh object hashes go under `source-trace-reproduction/receipts/`.

This procedure uses the community cache for the archive and its dependencies. Ordinary `leanchecker` module mode rechecks the declarations added by each companion against those imported objects. The saved checks and this procedure do not rebuild or replay the archive proofs. The exact source and historical object bindings are in [instrumented/README.md](instrumented/README.md). The commands here are derived from the saved runs. A fresh heavy run of this wrapper has not been performed.
