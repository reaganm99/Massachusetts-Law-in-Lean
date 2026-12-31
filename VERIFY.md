# Reproducing the results

Use Lean 4.24.0 and Python 3.9 or later with assertions enabled. The core checks use the Lean standard library and Python standard library. Node is optional. Run commands from the repository root unless indicated. Use a fresh checkout or copy because the batch scripts regenerate their output files.

## One substantive result

```sh
lean --version
lean v5/filing/Deadlines.lean
```

Find `MA.Calendar.feasible` and `MA.Calendar.weekendChanges` in the output. Read the two [source provisions and assumptions](README.md#a-counterexample-you-can-check) alongside the [Lean definitions](v5/filing/Deadlines.lean#L67-L92). The example can be checked with no external solver.

## Verify the snapshot and historical progress

```sh
python3 -B verify_snapshot.py
```

This recomputes the chapter counts, checks the generated module digests, reconciles the source IDs, and checks the source and line referenced by each proof. If a local v5 build exists it also checks its module hashes and all registered theorem names. It does not compile Lean.

## Rebuild the topic proof library

```sh
cd v5
python3 -B verify_batches.py
python3 -B browse_topics.py
cd ..
python3 -B verify_snapshot.py
```

The cold build runs all 629 v5 modules in clean temporary directories. Warnings fail the build. The checker rejects admitted proofs and collects Lean’s axiom reports. Of 30,663 named proofs, 12,127 have no axiom dependencies. Other reported dependencies are confined to `propext`, `Quot.sound` and `Classical.choice`. Independent checks on DGX Spark matched the local module, theorem and dependency records batch by batch. Only the local checks need to be run here.

Open `data/index.html` locally after extraction. To test the interface with a simulated DOM, run `node v5/test_index.js`. The script tests 20 filter combinations, four shortcuts, 57,997 evidence rows, source identifiers and matching Lean declaration lines.

## Rebuild the initial translations separately

```sh
cd v3
python3 -B check.py
```

This longer test rebuilds the shared definitions and runs synthetic examples against 364 generated Lean modules in `Articles/`. The expected totals are 42,986 nonempty records, 500,079 text segments, 315,479 candidate rules, and 182,356 duty or prohibition candidates. These counts are independent of the v5 proof totals.

## Limits of the checks

The repository includes the text snapshot, generated declarations, topic models, proof registry and verification scripts. Selected results were also checked with Z3 during development. Internal execution logs, original PDF archives, databases and development-only solver runs are excluded. The core Lean build, historical counts and registry can be checked without those dependencies. No external account or DGX hardware is required for the local verification.

A proof establishes a statement about its encoded model. Interpretation, factual predicates, version selection and completeness of the translation require separate review.

## Supplemental regulation checks

The verifier also reads source annotations in Lean modules and checks 874 additional declarations for 609 distinct supplemental files. Each annotation starts with `--%` and specifies the file key, citation, proposition and limits. Each module includes the source URLs. The [supplement index](PROGRESS.md#additional-regulations) identifies the agency source and the first theorem for each file. This test does not fetch the external documents or certify a translation.
