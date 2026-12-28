Edit schemas/api.json first. Coordinate breaking changes with the native team. Run `python3 scripts/generate.py` then `python3 scripts/generate.py --check --luac luac5.4`. The checks compile Lua without executing examples. Licensing remains undecided.

For the opt-in proposal see [authoring](proposals/v1/README.md). Use Python 3.9 or later. Run `python3 -m unittest discover -s tests` and both generator targets before review. The 0.1.0 SHA-256 snapshot covers the ordered parsed contract, ignoring formatting. Do not refresh it to accommodate a breaking change. Create a new versioned baseline only after coordinated promotion.

Run all three generator targets and the [release checks](distribution/maintainers.md) before submission. Packaging and signing tests use Node 20+ and Git. Only dist/ is disposable release output. Keep checked-in generated SDK contracts, handoffs and public fixture key under review.
