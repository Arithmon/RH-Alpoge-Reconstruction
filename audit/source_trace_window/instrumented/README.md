# Source hashes and diagnostics

The seven files under [NativeFamily](../NativeFamily) match the saved, uninstrumented compile inputs. The seven copies here match the instrumented inputs actually passed to Lean. Each corresponding plain diff inserts an import-load message outside the declarations and axiom queries at the end. The theorem statements and proof bodies are identical.

| Module | Import-load message | Axiom queries | Diff |
|---|---|---:|---|
| RetainedCore | `RUNPOD_IMPORTS_LOADED NativeFamily.RetainedCore` | 2 | [diff](RetainedCore.diff) |
| SelectedHyps | `RUNPOD_IMPORTS_LOADED NativeFamily.SelectedHyps` | 1 | [diff](SelectedHyps.diff) |
| LiveProducer | `RUNPOD_IMPORTS_LOADED NativeFamily.LiveProducer` | 3 | [diff](LiveProducer.diff) |
| Export | `RUNPOD_IMPORTS_LOADED NativeFamily.Export` | 2 | [diff](Export.diff) |
| Concrete | `RUNPOD_IMPORTS_LOADED NativeFamily.Concrete` | 4 | [diff](Concrete.diff) |
| NativeWindowNine | `RUNPOD_IMPORTS_LOADED NativeFamily.NativeWindowNine` | 2 | [diff](NativeWindowNine.diff) |
| SourceTrace | `EXTRA_IMPORTS_LOADED` | 5 | [diff](SourceTrace.diff) |

Each message is emitted by `#eval IO.eprintln`. Each axiom query is a `#print axioms` command. The six dependency files also add a blank line before their appended queries. [Source bindings](source-bindings.json) records both source hashes and the historical object hash for each module. In each case, the saved compile object has the hash given in the successful replay's command receipt.

For SourceTrace, the submitted file hashes to `f6004c9ac67366fc52ad19f567a920cef526878d9a5704753188a2b2b0f5fdef`. The instrumented file hashes to `0e563f64ec03a509277a91257fc2f5c3c62a4cef39bcc4e5d8a14fc1856ffd7a`. Both hashes and the replayed object hash agree with the [original SourceTrace binding](../receipts/kernel-replay-source-binding.json). The saved compile is labelled `NativeFamily.SourceTrace-all-fix1`. The separate `NativeFamily.SourceTrace-fix2` run produced a different object.
