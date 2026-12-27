# Project guide: think.bayes

`think.bayes` is a learnr2 tutorial package with one tutorial per
chapter of *Think Bayes* (2nd edition, 2023), covering computational
Bayesian inference from probability and Bayes tables through discrete
distributions, Poisson processes, decision analysis, hypothesis testing,
survival analysis, mark-and-recapture, regression, conjugate priors,
MCMC, and approximate Bayesian computation. The book teaches Python.
**These tutorials teach the same ideas in R.**

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored.

## The source

**[*Think Bayes*](https://allendowney.github.io/ThinkBayes2/)** (2nd
edition, 2023) by Allen B. Downey. Its source is
[AllenDowney/ThinkBayes2](https://github.com/AllenDowney/ThinkBayes2):
one Jupyter notebook per chapter in `soln/` (`soln/chap01.ipynb` through
`soln/chap18.ipynb`, `soln/chap19_v3.ipynb`, and `soln/chap20.ipynb`),
published online at
`https://allendowney.github.io/ThinkBayes2/<page>.html`.

**License: [CC BY-NC-SA
4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)** for the text,
per the repository README and notebooks (code is MIT). The guide’s *copy
and adapt* rules apply (§7, *The source’s license*), under both SA and
NC. Acknowledge in the last paragraph of each tutorial’s Summary with:
`Many sentences in this tutorial come from the chapter, used under the book's [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/).`

Each chapter’s tutorial:

| \# | Directory | Chapter | Source file |
|----|----|----|----|
| 1 | `probability` | [Probability](https://allendowney.github.io/ThinkBayes2/chap01.html) | `soln/chap01.ipynb` |
| 2 | `bayes-theorem` | [Bayes’s Theorem](https://allendowney.github.io/ThinkBayes2/chap02.html) | `soln/chap02.ipynb` |
| 3 | `distributions` | [Distributions](https://allendowney.github.io/ThinkBayes2/chap03.html) | `soln/chap03.ipynb` |
| 4 | `estimating-proportions` | [Estimating Proportions](https://allendowney.github.io/ThinkBayes2/chap04.html) | `soln/chap04.ipynb` |
| 5 | `estimating-counts` | [Estimating Counts](https://allendowney.github.io/ThinkBayes2/chap05.html) | `soln/chap05.ipynb` |
| 6 | `odds-and-addends` | [Odds and Addends](https://allendowney.github.io/ThinkBayes2/chap06.html) | `soln/chap06.ipynb` |
| 7 | `minimum-maximum-mixture` | [Minimum, Maximum, and Mixture](https://allendowney.github.io/ThinkBayes2/chap07.html) | `soln/chap07.ipynb` |
| 8 | `poisson-processes` | [Poisson Processes](https://allendowney.github.io/ThinkBayes2/chap08.html) | `soln/chap08.ipynb` |
| 9 | `decision-analysis` | [Decision Analysis](https://allendowney.github.io/ThinkBayes2/chap09.html) | `soln/chap09.ipynb` |
| 10 | `testing` | [Testing](https://allendowney.github.io/ThinkBayes2/chap10.html) | `soln/chap10.ipynb` |
| 11 | `comparison` | [Comparison](https://allendowney.github.io/ThinkBayes2/chap11.html) | `soln/chap11.ipynb` |
| 12 | `classification` | [Classification](https://allendowney.github.io/ThinkBayes2/chap12.html) | `soln/chap12.ipynb` |
| 13 | `inference` | [Inference](https://allendowney.github.io/ThinkBayes2/chap13.html) | `soln/chap13.ipynb` |
| 14 | `survival-analysis` | [Survival Analysis](https://allendowney.github.io/ThinkBayes2/chap14.html) | `soln/chap14.ipynb` |
| 15 | `mark-and-recapture` | [Mark and Recapture](https://allendowney.github.io/ThinkBayes2/chap15.html) | `soln/chap15.ipynb` |
| 16 | `logistic-regression` | [Logistic Regression](https://allendowney.github.io/ThinkBayes2/chap16.html) | `soln/chap16.ipynb` |
| 17 | `regression` | [Regression](https://allendowney.github.io/ThinkBayes2/chap17.html) | `soln/chap17.ipynb` |
| 18 | `conjugate-priors` | [Conjugate Priors](https://allendowney.github.io/ThinkBayes2/chap18.html) | `soln/chap18.ipynb` |
| 19 | `mcmc` | [MCMC](https://allendowney.github.io/ThinkBayes2/chap19_v3.html) | `soln/chap19_v3.ipynb` |
| 20 | `approximate-bayesian-comp` | [Approximate Bayesian Computation](https://allendowney.github.io/ThinkBayes2/chap20.html) | `soln/chap20.ipynb` |

## What this package sets

- **Reference tutorial:** `inst/tutorials/probability/`. Copy its
  patterns.
- **R, not Python.** Every answer chunk is R. Where the book uses
  Python’s `empiricaldist.Pmf` and `Cdf` objects, our tutorials
  represent discrete priors, likelihoods, and posteriors as tidyverse
  tibbles (`tibble(hypos = ..., prior = ...)` updated via
  `mutate(unnorm = prior * likelihood, posterior = unnorm / sum(unnorm))`),
  joint 2D grids with
  [`tidyr::expand_grid()`](https://tidyr.tidyverse.org/reference/expand_grid.html),
  and Chapter 19’s MCMC with plain R Metropolis/Gibbs samplers rather
  than PyMC. Never copy sentences that name Python functions, objects,
  or libraries (`Pmf`, `Cdf`, `pandas`, `NumPy`, `SciPy`, `PyMC`): adapt
  them to describe the R analysis or omit them.
- **Data.** Eight chapters read external data files, stored in `data/`
  with a `data/README.txt`: `probability` (`gss_bayes.csv.gz`),
  `decision-analysis` (`showcases.2011.csv`, `showcases.2012.csv`),
  `classification` (`penguins_raw.csv`), `inference` (`drp_scores.csv`,
  shared by `mcmc`), `survival-analysis` (`lamps.csv`, `2203951.csv`),
  `logistic-regression` (`challenger_data.csv`), `regression`
  (`2239075.csv.gz`, `marathon.csv`), and `mcmc` (`whr20.csv` plus
  shared `drp_scores.csv`).
- **Simulation.** Every chunk with randomness starts with `set.seed(1)`
  (and the prompt states the seed).
- **Voice questions:** every tutorial has three
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.

## Departures from the guide

None.
