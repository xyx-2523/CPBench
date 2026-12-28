# 8RT custom CCD for 8R8U

`8RT` is a full-residue CCD definition for N-chloroacetyl-D-Tyr1. It is built from the existing `DTY` component already present in the Boltz CCD cache.

Usage:

1. Copy the Boltz CCD cache to a task-local directory.
2. Set `BOLTZ_CACHE_DIR` to that directory.
3. Run `python build_8RT.py`.
4. Run `../command.sh` with `BOLTZ_CACHE_DIR` and `BOLTZ_CHECKPOINT` set.

The script modifies only the task-local `ccd.pkl`; it does not modify the global Boltz cache.

Topology caveat: the archived prediction has an official output but the predicted CAP-SG distance is 3.341 A, so the thioether geometry does not pass covalent-bond QC.
