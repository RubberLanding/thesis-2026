# Master's Thesis Blueprint: Architecture, Structure & Style Guide

**Title Idea:** *Multiresolution Smoothed Particle Hydrodynamics: Adaptive Refinement in TrixiParticles.jl*  
**Framework:** [TrixiParticles.jl](file:///home/nick/Desktop/master_thesis/TrixiParticles.jl)  
**Reference Paper:** Haftu, Muta, Ramachandran (2023), *Parallel adaptive weakly-compressible SPH for complex moving geometries*, Computer Physics Communications ([haftu_2023_adaptive.pdf](file:///home/nick/Desktop/master_thesis/docs/haftu_2023_adaptive.pdf))  
**Reference Codebase:** [asph_motion](file:///home/nick/Desktop/master_thesis/asph_motion) (PySPH)

---

## 1. Global Thesis Conventions & Style Manual

### 1.1 Academic Tone & Writing Style
* **Voice and Person:** Use first-person plural (*"we observe"*, *"we discretize"*) when detailing methodological decisions, or passive voice (*"the momentum equation is evaluated"*) when describing objective physical processes. Avoid informal idioms.
* **Tense Strategy:**
  * *Present tense* for established mathematical truths, algorithm definitions, and discussions of code architecture (*"Equation 4 defines the gather density"*, *"Algorithm 2 splits candidate particles"*).
  * *Past tense* for specific empirical experiments, run benchmarks, and historical citations (*"The simulation ran for 250 convective time units"*, *"Haftu et al. eliminated the background grid"*).
* **Cross-Referencing:** Every equation, figure, algorithm, table, and code listing must be explicitly referenced in the body text prior to or immediately adjacent to its visual presentation.
* **Tone**: Write in a formal, objective, and precise academic register suitable for a Master's thesis in computational physics and software engineering. Avoid colloquialisms, conversational transitions, and filler phrases.
* **Target Audience & Assumed Background:** Assume a graduate reader in computer science or applied mathematics who is **not** already familiar with CFD or SPH.
  * *Assumed known:* Basic multivariable calculus (gradient, divergence, Laplacian, Taylor expansion, integration by parts) and standard linear algebra.
  * *Advanced mathematics:* Do not derive advanced mathematical results from scratch; state the result clearly and cite the source paper.
  * *Fluid mechanics & SPH terms:* Give a brief one-sentence physical or numerical intuition when first introducing domain terms (e.g., Lagrangian vs. Eulerian frame, material derivative, divergence-free flow, Mach number, equation of state, particle pairing).
* **Clarity, Precision & Cause-and-Effect:**
  * Avoid decorative jargon or overly specific adjectives (e.g., *isothermal*, *elliptic*) unless they are directly needed—and if needed, briefly explain why.
  * Avoid vague placeholders (e.g., *"adds overhead"*, *"collects forces"*, *"Poisson system"*); state concretely what happens or omit the claim.
  * Always explain **cause and effect** before drawing a conclusion (e.g., show the one-line reason why $\Delta\rho/\rho_0 \sim \mathrm{Ma}^2$ or why EDAC + continuity density can drift).
* **Equation Provenance & Citation Verification:** Every non-trivial equation taken from the literature must explicitly cite its source paper and be adapted consistently to the thesis's notation. Maintain [citations.md](file:///home/nick/Desktop/master_thesis/thesis/guidelines/citations.md) as the master tracker recording each citation's BibTeX key, local PDF, verified section/equation/page numbers, and status, and add a short inline `% ref:` comment above each cited equation in `.tex` files. When drafting a section, flag any cited paper not yet in `../papers/`; once downloaded, read the PDF directly to verify every equation, claim, and BibTeX entry.
* **LaTeX Source Formatting:** Wrap prose and equations in `.tex` files to at most **120 characters per line** (targeting ~100 characters) for comfortable reading in the editor. Avoid em-dashes (`—`) in prose; use commas or parentheses instead.
* **Parentheses:** Limit the use of parentheses `()` in prose. Reserve them for brief, non-essential details, abbreviations on first use, and citations without interrupting the core sentence. Keep parentheticals brief and sparse so they do not slow readers down or signal uncertainty; turn longer explanations into their own sentence or clause.
* **Technical Integration:** Ensure smooth transitions between physical concepts, mathematical equations, and their Julia (TrixiParticles.jl) implementation. Introduce variables and parameters explicitly before using them in formulas.

### 1.2 Mathematical Notation System
Maintain strict consistency across all chapters:
* **Vectors & Tensors:** Bold lowercase for vectors ($\boldsymbol{r}, \boldsymbol{u}, \boldsymbol{f}$), bold uppercase for second-order tensors ($\boldsymbol{\sigma}, \boldsymbol{\tau}, \boldsymbol{I}$).
* **Scalars & Coordinates:** Italic Roman/Greek ($p, \rho, m, h, \nu, t, c_s$).
* **Discretized Entities:** Subscripts $i, j, k$ denote particle indices. Subscript $ij$ denotes particle difference: $\boldsymbol{r}_{ij} = \boldsymbol{r}_i - \boldsymbol{r}_j$, $r_{ij} = \|\boldsymbol{r}_{ij}\|$.
* **Smoothing Lengths & Kernels:** $W_{ij}(h_i) \equiv W(r_{ij}, h_i)$, $\nabla_i W_{ij} \equiv \frac{\partial W(r_{ij}, h_i)}{\partial \boldsymbol{r}_i} = \frac{\boldsymbol{r}_{ij}}{r_{ij}} \frac{dW}{dr}$.
* **Time Discretization:** Superscripts indicate discrete time levels: $t^n, t^{n+1/2}, t^{n+1}$.
* **Transport Formulation:** Tildes indicate transport velocity fields ($\tilde{\boldsymbol{u}}_i$) distinct from physical velocities ($\boldsymbol{u}_i$).

### 1.3 Code and Algorithmic Presentation
* **Algorithms:** Formal algorithmic blocks with explicit *Inputs*, *Outputs*, *Preconditions*, and line-numbered loops.
* **Julia Code Listings:** Reserve listings for key type hierarchies, dispatch patterns, and kernel abstractions (e.g., `ParticleRefinement`, `HexagonalSplitting`, callback hook). Avoid raw low-level memory loops in listings; place detailed implementation mechanics in dedicated architecture diagrams and call-chain flowcharts.

---

## 3. Outline

---

### Chapter 1: Introduction and Motivation

### Chapter 2: Mathematical and Physical Foundations

### Chapter 3. Key Visuals & Tables

### Chapter 4: Implementation in TrixiParticles.jl

### Chapter 5: Experiments, Verification, and Validation

### Chapter 6: Conclusion and Outlook

## 4. Work Plan & Writing Milestones
