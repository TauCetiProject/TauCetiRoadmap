# Fingerprint changes

One TOML file per pull request that changes what an existing section requires, saying for each such
section whether the change is `editorial` or `strengthened`. A file is never edited once it has
landed. Run `python3 .github/scripts/check_fingerprint_changes.py --base main` for the entries and a
file name. A file of `[[conversion]]` entries, which `convert_fingerprints.py` writes, gives instead
the fingerprints of one text under two rules. The formats and the rules are in
[`goals/README.md`](../README.md#changes-to-what-a-section-requires).
