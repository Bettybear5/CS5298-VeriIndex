# Evidence index

- `e1-determinism.txt`: repeated runs and reversed-input check.
- `e2-correctness.txt`: independent recomputation of `deposit_total`.
- `e3-tamper.txt`: one lying node under 2-of-3 and 3-of-3.
- `e4-registry.txt`: local-anvil deploy, submit/read, unauthorized revert, update.
- `e5-e2e.txt`: captured `scripts/reproduce.sh` transcript.
- `e6-user-study.md`: three external users, task times, feedback (pending).
- `evaluation.json`: machine-readable output of `veriindex evaluate`.
- `lyquid-run-direct.json`: GitHub Actions single-node devnet run (direct path).
- `lyquid-oracle-multinode.json`: 4-node Docker devnet, full oracle two-phase path with 3-of-4 quorum.
- `lyquid-oracle-multinode.txt`: captured propose -> validate -> update log excerpts.
