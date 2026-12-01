# Master's Thesis Project Memory & Knowledge Base

**Working Title:** Multiresolution Smoothed Particle Hydrodynamics: Adaptive Refinement in TrixiParticles.jl  
**Author:** Nick  
**Context:** Master's Thesis at the intersection of Computer Science, Scientific Computing, and Computational Fluid Dynamics.  
**Core Framework:** `TrixiParticles.jl` (Julia)  
**Primary Reference Paper:** Haftu, Muta, Ramachandran (2023), *Parallel adaptive weakly-compressible SPH for complex moving geometries*, CPC.  
**Reference Implementation:** `asph_motion` (PySPH)

---

## 1. Key Papers & Theoretical Lineage

1. **Foundations of Modern SPH:**
   - **Monaghan (2005):** *Smoothed particle hydrodynamics*, Reports on Progress in Physics. (Comprehensive reference on SPH formulation, conservation properties, symmetrized gradients).
   - **Price (2012):** *Smoothed particle hydrodynamics and magnetohydrodynamics*, JCP. (Best pedagogical introduction to kernel interpolation, variable smoothing length $h$, and variational derivations).

2. **The EDAC Incompressible/Weakly-Compressible Formulation:**
   - **Clausen (2013):** *Entropically damped artificial compressibility for SPH*, Phys. Rev. E. (Original EDAC formulation replacing stiff equation of state with a pressure evolution equation containing physical + numerical damping).
   - **Ramachandran & Puri (2019):** *Entropically damped artificial compressibility with SPH*, Computers & Fluids. (Practical variable-viscosity EDAC formulation used in PySPH and Haftu et al.).

3. **Variable Smoothing Length ($h$) & Density:**
   - **Vacondio et al. (2012):** *Variable-resolution for SPH: a dynamic approach*, IJNMF. (Derivation of gradient correction factor $\beta_i$, symmetric operator forms when $h_i \ne h_j$).
   - **Hernquist & Katz (1989):** Summation density gather form $\rho_i = \sum_j m_j W(r_{ij}, h_i)$.

4. **Particle Regularization & Shifting:**
   - **Lind et al. (2012) / Sun et al. (2017):** Fickian / particle shifting technologies (PST) to eliminate tensile instability, particle disorder, and clustering without introducing numerical dissipation.
   - **Adami, Hu, Adams (2013):** Transport velocity formulation $\tilde{\boldsymbol{u}}_i = \boldsymbol{u}_i + \delta\boldsymbol{u}_i$.

5. **Boundary Conditions:**
   - **Adami et al. (2012):** Generalized wall boundary condition using dummy particles with Shepard extrapolation of velocity and pressure.
   - **Lastiwka et al. (2009):** Permeable / non-reflecting characteristic boundary conditions for inlet and outlet.

6. **Adaptive Refinement & Multiresolution SPH:**
   - **Feldman & Bonet (2007):** Dynamic particle refinement, 2D hexagonal 7-daughter splitting.
   - **Vacondio et al. (2013, 2016):** Splitting and merging criteria, mass/momentum conservation, variable mass SPH.
   - **Muta & Ramachandran (2022):** Background-particle-based adaptive EDAC-SPH.
   - **Haftu, Muta, Ramachandran (2023):** Background-free adaptive EDAC-SPH for moving bodies (the primary blueprint).

---

## 2. Strict Verification & Citation Protocol (Accountability Standard)

* **Mandatory Grounding in Papers:** Every major physical, mathematical, or algorithmic claim made during planning, explanations, and thesis drafting must be directly supported by a source in `/home/nick/Desktop/master_thesis/papers` or `/home/nick/Desktop/master_thesis/docs`.
* **Exact Citation Format:**
  * **File Name & Reference:** e.g., `price_2010_sph.pdf` (Price, 2012)
  * **Page Number & Exact Locator:** Page number in the PDF, along with exact line number or relative position (e.g., *"page 7, 2nd line below Eq. 16"*, *"page 19, 4th line below Eq. 83"*).
  * **Direct Verbatim Quote:** The exact quote from the text that substantiates the claim.
* **Missing Paper Protocol:** If a claim, derivation, or formula cannot be directly verified with a currently downloaded paper, I must explicitly state: *"I cannot support this claim with our current local papers; we need to find and download [Paper/Topic] together."* We will locate it, agree on it, and download it before proceeding.
* **Exemption for Universal Fundamentals:** Basic textbook knowledge that is universally assumed in graduate-level STEM and does not require a literature citation in a Master's thesis (e.g., $L = T - V$ in classical mechanics, standard vector calculus identities, definition of the divergence theorem) is exempt from paper citations.

---

## 3. Verified Conceptual Foundations (Grounded Log)

### A. The Lagrangian of an SPH Fluid & Why We Start With It
* **Source:** `papers/price_2010_sph.pdf`
* **Claim 1 (Definition of $L$ and internal energy as potential energy):** In SPH, the discrete Lagrangian is $L = T - V$, where the thermal/internal energy $u$ represents the potential energy $V$.
  * **Location:** Page 7, Section 3.1, lines 3–8 (under Eq. 15):
  * **Direct Quote:** *"As is usual, the Lagrangian is simply given by $L = T - V$, (15) where $T$ and $V$ are the kinetic and potential (in this case, thermal) energies respectively. For a system of point masses with velocity $\boldsymbol{v} \equiv d\boldsymbol{r}/dt$ and internal energy per unit mass $u$, we have $L = \sum_b m_b \left[ \frac{1}{2} v_b^2 - u_b(\rho_b, s_b) \right]$ (16)"*
* **Claim 2 (Why start from the Lagrangian):** Starting from the Lagrangian guarantees that the resulting discrete particle equations automatically satisfy exact conservation of linear momentum, angular momentum, and energy without needing continuum PDEs.
  * **Location:** Page 7, Section 3, lines 1–6:
  * **Direct Quote:** *"The reader at this point may wonder why we have spent so long discussing nothing else except the density estimate. The reason is that this is the only real freedom one has if one wishes to obtain a fully conservative SPH algorithm, at least in the absence of dissipative terms. This is because the rest of the SPH algorithm can be derived entirely from the density estimate."*
  * **Location:** Page 7, Section 3.1, lines 13–17:
  * **Direct Quote:** *"In other words the Hamiltonian properties are directly present in the discrete system and the motions will be constrained to obey the symmetries and conservation properties of the discrete Lagrangian."*
* **Claim 3 (The SPH Paradox: Why a 'bad' gradient in Taylor errors is required for stability):** Symmetric, momentum-conserving pressure gradients produce an intrinsic repulsive force that acts as an automatic remeshing mechanism, keeping the particle lattice isotropic and regular.
  * **Location:** Page 19, lines 13–21 (below Eq. 83):
  * **Direct Quote:** *"In other words, the Hamiltonian SPH formulation – or more generally any formulation which respects local conservation of momentum between particle pairs – contains an intrinsic 're-meshing' procedure and the particles are constrained to remain locally ordered at all times. [...] This is the paradox of SPH: One deliberately chooses a bad gradient estimate (in the linear errors) in order to obtain a good gradient estimate (because the particles stay regular)."*

---

## 4. Agreed Architectural & Chapter Decisions
* **Chapter 2 Focus:** Tailored for a CS background — bridge physical principles (Navier-Stokes) to discrete particle equations (EDAC, variable-$h$, boundary extrapolation) with explicit explanations of *why* each term exists (stability, conservation, preventing particle clustering).

