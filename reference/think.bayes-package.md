# Tutorials for Think Bayes, in R

The think.bayes package provides interactive tutorials on Bayesian
probability, grid approximation, conjugate priors, hierarchical and
regression models, survival analysis, MCMC, and Approximate Bayesian
Computation, done in R.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*Think Bayes* (2nd edition) by Allen B. Downey. Tutorials are built with
the learnr2 package: Quarto documents rendered to static web pages.
Students do the work in their own `analysis.qmd`, using AI, and submit
evidence of each step.

## Tutorials

- **Probability** (probability): Chapter 1 — Linda the Banker,
  conjunction, conditional probability, the multiplication rule, Bayes's
  Theorem, and the law of total probability in the General Social Survey

- **Bayes's Theorem** (bayes-theorem): Chapter 2 — diachronic Bayes,
  Bayes tables, the Cookie and M&M problems, sequential dice updating,
  and the Monty Hall problem under host bias

- **Distributions** (distributions): Chapter 3 — discrete probability
  mass functions as tibbles, sequential updates for cookies and dice,
  the 101 Bowls problem and MAP, sampling without replacement, and
  uniform versus triangle priors

- **Estimating Proportions** (estimating-proportions): Chapter 4 — the
  Euro problem, the binomial distribution, uniform and triangle priors,
  posterior MAP, mean, median, and credible intervals, swamping the
  priors, and noisy measurements

- **Estimating Counts** (estimating-counts): Chapter 5 — the train
  problem, prior sensitivity, power-law priors, quantiles and credible
  intervals, the German tank problem, informative priors, and Bayesian
  versus classical unbiased estimators

- **Odds and Addends** (odds-and-addends): Chapter 6 — odds, Bayes's
  Rule, Bayes factors and Oliver's Blood, sequential log-odds updates,
  distributions of sums, and forward and inverse inference on gluten
  sensitivity

- **Minimum, Maximum, and Mixture** (minimum-maximum-mixture): Chapter 7
  — cumulative distribution functions, quantiles, distributions of
  maxima and minima, finite mixtures, and Bayesian posterior predictive
  distributions

- **Poisson Processes** (poisson-processes): Chapter 8 — Poisson
  processes, exponential inter-arrival times, gamma priors and conjugate
  updates, probability of superiority, posterior predictive Poisson
  mixtures

- **Decision Analysis** (decision-analysis): Chapter 9 — kernel density
  priors, normal error models, posterior updating, win-probability
  maximization, and expected-gain bidding on The Price Is Right
  Showcases

- **Testing** (testing): Chapter 10 — Bayesian hypothesis testing,
  marginal likelihoods, Bayes factors, prior sensitivity on the Euro
  problem, multi-armed bandits, exploration versus exploitation, and
  Thompson sampling

- **Comparison** (comparison): Chapter 11 — two-dimensional joint grid
  distributions, binary and logistic comparison likelihoods, marginal
  and conditional posteriors, height comparisons, and Bayesian Elo chess
  rating updates

- **Classification** (classification): Chapter 12 — Gaussian
  likelihoods, naive Bayesian classification, empirical CDFs, covariance
  matrices, correlated bivariate and multivariate normal classifiers,
  and independence overconfidence

- **Inference** (inference): Chapter 13 — joint two-dimensional priors
  and posteriors for normal parameters, marginal posteriors, posterior
  distributions of group differences, Cohen's effect size, Basu's
  theorem, and normal, chi-square, and Student's t updates from summary
  statistics

- **Survival Analysis** (survival-analysis): Chapter 14 — Weibull and
  gamma survival models on two-dimensional grids, right-censored and
  interval-censored likelihoods, and posterior predictive exceedance
  distributions.

- **Mark and Recapture** (mark-and-recapture): Chapter 15 —
  hypergeometric sampling without replacement, multinomial capture
  histories, two-parameter grizzly bear capture-recapture, the Lincoln
  index, three-parameter joint grids, and credible interval sensitivity

- **Logistic Regression** (logistic-regression): Chapter 16 — log odds,
  inverse-logit transformation, two-dimensional grid Bayesian logistic
  regression, Empirical Bayes bounds, transforming marginal
  distributions, and Space Shuttle Challenger O-ring failure predictions

- **Regression** (regression): Chapter 17 — three-parameter Bayesian
  linear regression on a grid, centering predictors, marginalizing
  nuisance sigma, Norfolk County snowfall trends, and posterior
  predictive forecasts for a two-hour marathon

- **Conjugate Priors** (conjugate-priors): Chapter 18 — gamma-Poisson,
  gamma-exponential, beta-binomial, and Dirichlet-multinomial conjugate
  updates, marginal beta distributions, comparing online sellers and
  species prevalences

- **MCMC** (mcmc): Chapter 19 — the curse of dimensionality, prior and
  posterior predictive checks, random-walk Metropolis sampling,
  multi-chain diagnostics, and standardized Bayesian multiple regression

- **Approximate Bayesian Computation** (approximate-bayesian-comp):
  Chapter 20 — reciprocal doubling time, stochastic tumor-growth
  simulation, implicit joint distributions, hierarchical dilution error,
  rejection ABC, tolerance thresholds, likelihood-weighted ABC

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "think.bayes")`

## See also

Useful links:

- <https://learnr2-tutorials.github.io/think.bayes/>

- <https://github.com/learnr2-tutorials/think.bayes>

- Report bugs at
  <https://github.com/learnr2-tutorials/think.bayes/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]

Authors:

- David Kane <dave.kane@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
