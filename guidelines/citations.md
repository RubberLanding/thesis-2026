# Citation Provenance & Verification Tracker

Master tracker mapping every citation in the thesis to its local PDF in `../papers/`, verified
section/equation/page numbers, and verification status.

- **Verified:** Checked directly against the downloaded PDF in `../papers/`.
- **Pending PDF:** Paper not yet in `../papers/`; verify equations, claims, and BibTeX metadata once downloaded.

---

## Chapter 2: Mathematical and Physical Foundations (`chapters/02_foundations.tex`)

| Thesis Section | BibTeX Key | Local PDF (`../papers/`) | Section / Equations / Pages | Supports | Status |
|---|---|---|---|---|---|
| §2.1 | `lucy1977numerical` | `lucy_1977_fission.pdf` | §I–II (pp. 1013–1015, PDF pp. 1–3) | Original introduction of SPH | Verified |
| §2.1 | `gingold1977smoothed` | `gingold_1977_sph-stars.pdf` | pp. 375–389 (scanned MNRAS article) | Original introduction of SPH | Verified |
| §2.1.1–2.1.3, §2.2.1, §2.3, §2.5 | `monaghan2005smoothed` | `monaghan_2005_sph.pdf` | §2.1–2.6 (pp. 7–16), §3.1 & §5.1 (pp. 18, 22–25), §10 (p. 44) | Kernel properties, $\mathcal{O}(h^2)$ integral error, summation density, diff/sym gradients, momentum conservation, $\mathrm{Ma} \le 0.1$, CFL/viscous $\Delta t$ | Verified |
| §2.1.1–2.1.3, §2.2.2 | `price2012smoothed` | `price_2010_sph.pdf` | §2.2–2.3 (pp. 3–6), §4.1–4.6 (pp. 13–18), §5.3 (p. 21), §6.1 (p. 23) | Kernel properties & pairing instability, discrete Taylor consistency ($C^0/C^1$), diff/sym gradients, tensile instability, SPH Laplacian | Verified |
| §2.1.3 | `brookshaw1985method` | *(missing)* | — | Brookshaw SPH Laplacian (`eq:sph_laplacian`) | Pending PDF |
| §2.1.3, §2.2.2 | `morris1997modeling` | `morris_1997_low-reynold.pdf` | §2.6 (pp. 217–218, PDF pp. 4–5, Eqs. 17–22) | Hybrid finite-difference/SPH Laplacian & symmetric dynamic viscosity $\mu_i + \mu_j$ (`eq:sph_laplacian`, `eq:discrete_momentum`) | Verified |
| §2.2.1 | `clausen2013entropically` | `claußen_2013_edac.pdf` | §II.B–C (pp. 3–4, Eq. 12) | Original EDAC pressure evolution equation & $\mathcal{O}(\mathrm{Ma}^2)$ convergence | Verified |
| §2.2.1–2.2.2 | `ramachandran2019entropically` | `ramachandran_2019_edac.pdf` | §2 (pp. 4–5), §3.1–3.2 (pp. 6–11) | Adaptation of EDAC to SPH, $\nu_e = \alpha_e c_s h / 8$, average pressure reduction (§3.2) | Verified |
| §2.2.1 | `muta2022efficient` | `matu_2022_adaptive-resolution.pdf` | §2 (pp. 5–8) | Extension of EDAC-SPH to adaptive spatial resolution | Verified |
| §2.2.2 | `vacondio2012variable` | `vacondio_2012_variableh.pdf` | §2 (pp. 2–3) | Variable-resolution SPH formulation & $\beta_i$ gradient correction | Verified |
| §2.2.1–2.2.2, §2.4.3, §2.5 | `haftu2023parallel` | `haftu_2023_adaptive.pdf` | §2 (pp. 5–8, Eqs. 1–12), §2.1 (p. 9, Eqs. 17–19), §2.2 (pp. 9–10, Eqs. 20–22), §2.3 (pp. 10–11, Eqs. 23–31) | Gather density, $\beta_i$, averaged $\nabla \overline{W}_{ij}$, discrete variable-$h$ momentum & EDAC pressure, harmonic $\nu_{e,ij}$, hydrodynamic forces & $C_d, C_l$, PEC & $\Delta t$ limit | Verified |
| §2.2.2 | `cleary1999conduction` | `cleary_1999_conduction.pdf` | §2.3 (p. 233, PDF p. 7, Eqs. 23–27) | Harmonic mean diffusion coefficient $\nu_{e,ij}$ (`eq:edac_harmonic_viscosity`) | Verified |
| §2.2.2, §2.4.1 | `adami2012generalized` | `adami_2012_wall-boundary.pdf` | §3.2 (p. 7060, PDF p. 4, Eq. 10), §4 (pp. 7061–7062, PDF pp. 5–6) | Volume-averaged viscosity, dummy wall pressure extrapolation (`eq:adami_pressure`), free-slip vs. no-slip reflected velocity (`eq:adami_velocity`) | Verified |
| §2.3 | `monaghan2000sph` | `monaghan_2000_tensile-instability.pdf` | §1–2 (pp. 290–293, PDF pp. 1–4, Eqs. 2.3–2.4) | Tensile instability & artificial repulsion term in concentration gradient (`eq:concentration_gradient`) | Verified |
| §2.3 | `xu2009accuracy` | `xu_2009_ishp.pdf` | §2.2 (p. 6705, PDF p. 3), §3.4 (pp. 6710–6711, PDF pp. 8–9) | Particle clustering along streamlines, original particle shifting & Taylor property correction (`eq:taylor_property_correction`) | Verified |
| §2.3 | `lind2012incompressible` | `lind_2012_isph-free-surface.pdf` | §2.2 (pp. 1502–1503, PDF pp. 4–5, Eqs. 19–23) | Fickian particle shifting (`eq:fickian_shifting`), concentration gradient with repulsion term (`eq:concentration_gradient`), Taylor property correction (`eq:taylor_property_correction`) | Verified |
| §2.3 | `sun2017consistent` | `sun_2017_shifiting.pdf` | §2 (pp. 4–7) | Consistent Fickian particle shifting & tensile-instability repulsion term | Verified |
| §2.4.2 | `lastiwka2009permeable` | `lastiwka_2008_boundary.pdf` | §3 (pp. 4–5), §4 (pp. 5–7, Fig. 1), §5 (pp. 8–9, Eqs. 10–15) | Inflow/outflow buffer zones, particle creation/removal, non-reflecting characteristic BCs ($J_1, J_2, J_3$) | Verified |
| §2.5 | `ranocha2022optimized` | `ranocha_2021_rungekutta.pdf` | §2.1 (p. 3), §6 (pp. 15–17, `RK3(2)5F[3S*+]` = `RDPK3SpFSAL35`) | Optimized low-storage FSAL Runge--Kutta schemes used in `TrixiParticles.jl` | Verified |
