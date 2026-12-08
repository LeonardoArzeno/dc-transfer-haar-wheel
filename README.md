# Sieve Symmetry, Unit-Group Antiperiodicity, and the Multiscale Haar-Wavelet Reduction of DC-Cancellation Transfer

**Author:** Leonardo Arzeno ([ORCID: 0009-0006-0536-4673](https://orcid.org/0009-0006-0536-4673))  
**Date:** December 2026

## Contents

- [`paper/dc_transfer_symmetry_sieve.pdf`](paper/dc_transfer_symmetry_sieve.pdf) — Complete 9-page preprint (`amsart`, zero compilation errors/warnings).
- [`paper/dc_transfer_symmetry_sieve.tex`](paper/dc_transfer_symmetry_sieve.tex) — Full LaTeX source.
- [`lean/CascataHaar.lean`](lean/CascataHaar.lean) — Standalone pure Lean 4 formalization (zero `sorry`, zero extra axioms, no external dependencies) of the exact Haar-cascade telescoping identity (`identidade_cascata_haar`), triangle bound (`cota_cascata_haar`), and finite-wheel contradiction reduction (`reducao_wavelet_roda`).

## Summary

Working strictly within the intrinsic neighbour-pair operation $((a+b)/2)^2 - ab = k^2$ (isolating twin primes as the global minimum $k = 1$ without an external additive shift $+2$), this paper:

1. Synthesizes the free unit-group action $\mathrm{Par}(A) \simeq A^\times \times \mathrm{Minimo}(A)$, the odd minima count $|\mathrm{Minimo}(A_z)| = \prod_{3\le p\le z}(p-2)$, strict antiperiodicity $s_M(M+x) = -s_M(x)$, exact wheel DC cancellation $D_{\mathrm{wheel}}(2M) = 0$, and the exact algebraic dichotomy for general half-gaps $k$ ($k = 2^a$ antiperiodic vs. $p \mid k$ periodic).
2. Proves the unconditional cubic Hölder divergence floor $|D_{\mathrm{real}}(M)| \ge H(n_0, M) \sim \frac{1}{4} X (\log X)^2$ whenever $\sigma(n)$ freezes, and shows why retreating to an unsigned double sieve destroys both $D_{\mathrm{wheel}}(2M) = 0$ and the cubic Hölder barrier.
3. Establishes a **multiscale Haar-wavelet reduction purely inside the finite wheel $\mathbb{Z}/2P(z)\mathbb{Z}$** via complete-box coincidence on $(z, z^2)$, reducing infinitely many twin primes to a sublinear detail bound $|d_j(a_{P(z)}, z^2)| \le C (2^{j+1} z^2)^\theta$ ($\theta < 1$).
4. Decomposes the remaining open problem via Parseval/Fejér on $\mathbb{Z}/2M\mathbb{Z}$ into two clean spectral statements along the primorial odometer tower $M_r \to p_{r+1} M_r$: **Open Lemma A** (spectral flatness) and **Open Lemma B** (phase rigidity at $x = 0$).
5. Reports exact computational audits on finite primorial wheels ($z \in \{5, 7, 11, 13, 17\}$, up to $2M = 1{,}021{,}020$) and on exact prime-count and gap-histogram data up to $4 \times 10^{18}$ (continuous $L^1$ integral $9.0004 \times 10^{21}$ vs. exact cubic Hölder floor $1.7439 \times 10^{21}$, ratio $5.1611$; flat low-frequency PSD and diffusive Haar scaling $\theta_{\mathrm{Haar}} \in [0.41, 0.53]$ across 13 decades up to $8.19 \times 10^{17}$).

> **Scope:** This repository does **not** claim a proof of the Twin Prime Conjecture; Open Lemmas A and B remain open.

## Verification

- **Lean 4:**
  ```bash
  lean lean/CascataHaar.lean
  ```
- **LaTeX:**
  ```bash
  cd paper && pdflatex dc_transfer_symmetry_sieve.tex && pdflatex dc_transfer_symmetry_sieve.tex
  ```

## License

- Manuscript (`paper/`): Creative Commons Attribution 4.0 International (CC BY 4.0).
- Formalization (`lean/`): MIT License.

## Zenodo records and commits

Each Zenodo record below corresponds to the source state of the commit next to it.

| Zenodo record | Commit |
|---|---|
| [10.5281/zenodo.24936649](https://doi.org/10.5281/zenodo.24936649) (preprint) | [`3dca0dcad8c5c2eeaefa57c6bcf1def6c29afa4c`](https://github.com/LeonardoArzeno/dc-transfer-haar-wheel/tree/3dca0dcad8c5c2eeaefa57c6bcf1def6c29afa4c) (tag `v1.0.0`) |
