
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Think Bayes Tutorials, in R

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/think.bayes/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/think.bayes/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/think.bayes/>

## About this package

**think.bayes** is a collection of tutorials, one per chapter,
accompanying [*Think Bayes*](https://allendowney.github.io/ThinkBayes2/)
(2nd edition) by Allen B. Downey. The book teaches Python; **these
tutorials teach the same Bayesian methods in R**, representing discrete
prior and posterior distributions directly with tidyverse tibbles.
Students work through each chapter’s ideas, using AI to build an
analysis in their own Quarto document. Built with
**[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a
Quarto document rendered to a static web page.

The tutorials use sentences from the book, some adapted, under its [CC
BY-NC-SA 4.0
license](https://creativecommons.org/licenses/by-nc-sa/4.0/). That
material may not be used commercially, and stays under the same license.
The book’s Python code is not copied. Everything else in the package is
MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/think.bayes", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/). The tutorials assume
students already know the tidyverse and **ggplot2**, for example from
the first eight tutorials of
[**wickham.r4ds**](https://github.com/learnr2-tutorials/wickham.r4ds).

## Suggested paths

The book’s chapters build progressively from Bayes’s theorem on discrete
grids to joint distributions, survival models, regression, conjugate
priors, and MCMC.

- **A full course:** the tutorials in order, Chapters 1 to 20.
- **Grid-based Bayesian foundations:** Chapters 1 to 10.
- **Joint models, regression, and MCMC:** Chapters 1 to 5, then 11 to
  20.

No tutorial relies on setup done in another.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "probability",
                          package = "think.bayes")

One tutorial accompanies each of the book’s twenty chapters:

- *Probability* (“probability”). Chapter 1: computing probabilities,
  conjunctions, and conditional probabilities in 49,290 General Social
  Survey responses, testing the Linda the Banker conjunction fallacy,
  and plotting the rising alignment between liberal views and Democratic
  identification from 1974 to 2016, then verifying the multiplication
  rule, Bayes’s Theorem, and the law of total probability across
  political groups and survey decades. <!-- 1 -->
- *Bayes’s Theorem* (“bayes-theorem”). Chapter 2: diachronic Bayesian
  updating and Bayes tables in R tibbles, starting from the Cookie and
  1994/1996 M&M problems and tracking five polyhedral dice across six
  sequential rolls until the 8-sided die reaches 91.6%; then solving the
  Monty Hall problem and its host-bias variations with exact Bayes
  tables and 50,000 simulated games, showing that switching wins 2/3
  overall and never falls below 50%. <!-- 2 -->
- *Distributions* (“distributions”). Chapter 3: representing discrete
  probability mass functions as normalized tibbles, updating
  sequentially across cookie draws, multi-roll dice sequences, and 101
  cookie bowls to find the MAP at Bowl 67, and comparing sampling
  without replacement against uniform and triangle priors across 3, 12,
  and 30 draws. <!-- 3 -->
- *Estimating Proportions* (“estimating-proportions”). Chapter 4:
  checking Barry Blight’s 6.6% fair-coin tail probability with the
  binomial distribution, then estimating the Belgian one-euro coin’s
  head probability across a 101-point grid under uniform and triangle
  priors, both peaking at 56% with a 90% credible interval from 51% to
  61%; then testing binomial likelihoods against floating-point
  underflow, accounting for randomized-response and sensor
  misclassification noise, and watching uniform, triangle, and
  concentrated priors converge as sample size grows from 25 to 1,250
  spins. <!-- 4 -->
- *Estimating Counts* (“estimating-counts”). Chapter 5: estimating
  unknown population counts from observed serial numbers. The first
  topic tackles Mosteller’s train problem after spotting locomotive
  \#60, showing that uniform-prior posterior means swing from 207 to 552
  across upper bounds until a power-law firm-size prior and three
  sightings (#30, \#60, \#90) stabilize the estimate near 133
  locomotives. The second topic builds 90% credible intervals and
  analyzes the World War II German tank problem inside 100-number serial
  blocks, where bounded Bayesian posterior means avoid the classical
  unbiased estimator’s overshoots past 100 (up to 149) and cut root mean
  squared error from 20.6 to 12.8 tanks. <!-- 5 -->
- *Odds and Addends* (“odds-and-addends”). Chapter 6: updating prior
  odds with Bayes factors and sequential log-odds weights of evidence in
  the Cookie, Oliver’s Blood, Elvis’s twin, and Seattle umbrella
  problems, where matching common type O blood lowers Oliver’s odds
  (Bayes factor 0.833) and three 67%-reliable witnesses reach only 47.1%
  from a 10% base rate, followed by discrete convolutions of dice sums
  and a double-blind gluten trial where 12 correct identifications out
  of 35 point to 0 to 8 sensitive subjects rather than one-third.
  <!-- 6 -->
- *Minimum, Maximum, and Mixture* (“minimum-maximum-mixture”). Chapter
  7: cumulative distribution functions, quantiles, and exact
  distributions of maxima and minima applied to *Dungeons & Dragons*
  best-three-of-four dice rolls (where 57% of characters beat 15 on
  their best attribute while 30% fall below 8 on their worst) and
  Poincaré’s loaves of bread, followed by finite mixtures of discrete
  dice and Bayesian posterior predictive distributions across unknown
  weapons. <!-- 7 -->
- *Poisson Processes* (“poisson-processes”). Chapter 8: Poisson goal
  counts, exponential waiting times between goals, and gamma-Poisson
  updates for the 2018 World Cup final (France 4, Croatia 2), pulling a
  1.4-goal prior mean to 2.70 for France and 1.70 for Croatia; then
  computing France’s 75.0% probability of superiority and building
  posterior predictive Poisson mixtures to find a 57.0% regulation win
  rate, 16.5% tie rate, and 65.3% overall rematch win probability.
  <!-- 8 -->
- *Decision Analysis* (“decision-analysis”). Chapter 9: kernel density
  estimation, normal error models, and Bayesian decision analysis on 313
  Showcase pairs from *The Price Is Right*. The first topic tidies two
  seasons of transposed Showcase records, builds smooth priors with
  `density()`, and updates contestant guesses of \$23,000 and \$38,000
  into narrower posteriors centered at \$26,225 and \$34,205. The second
  topic averages the show’s asymmetric overbid penalty and \$250
  double-Showcase bonus across the full posterior, showing why optimal
  bids sit at \$21,000 and \$29,000 to maximize win probability and
  \$22,000 and \$30,000 to maximize expected gain. <!-- 9 -->
- *Testing* (“testing”). Chapter 10: marginal likelihoods and Bayes
  factors on the Belgian euro coin (140 heads in 250 spins), showing
  that symmetric two-point biases favor bias up to K = 3.04 while
  triangle (K = 0.84) and uniform (K = 0.47) priors favor fairness,
  followed by Thompson sampling across four slot machines (win rates 10%
  to 40%), which directs 68 of 100 pulls to the 40% machine and earns 40
  wins. <!-- 10 -->
- *Comparison* (“comparison”). Chapter 11: building two-dimensional
  joint distributions on a grid to infer the heights of two US adult men
  from seeing only that A stands taller than B, shifting their expected
  heights 8.8 cm apart (182.4 vs 173.6 cm) and extracting marginal and
  conditional posteriors. The second topic updates uncertain Elo chess
  ratings after a 1600-rated underdog beats an 1800-rated opponent,
  shifting both ratings by 36.9 points toward each other and more than
  doubling the underdog’s probability of superiority from 7.2% to 16.0%.
  <!-- 11 -->
- *Classification* (“classification”). Chapter 12: classifying 342
  Antarctic penguins into Adélie, Chinstrap, and Gentoo using Gaussian
  feature likelihoods and a naive Bayesian classifier across four body
  measurements (reaching 96.8% accuracy), then modeling positive
  within-species trait correlations with bivariate and multivariate
  normal distributions to curb naive Bayes overconfidence on unusually
  large males and small females (99.1% accuracy). <!-- 12 -->
- *Inference* (“inference”). Chapter 13: estimating the population mean
  and standard deviation of third-grade Degree of Reading Power scores
  on a two-dimensional grid after uncovering a 21-line header, finding
  that directed reading activities raise mean scores from 41.5 to 51.5
  while narrowing classroom spread, then computing the posterior
  distribution of the difference (a 9.95-point expected gain, 90%
  credible interval 2.4 to 17.4, 98% probability of superiority, and
  Cohen’s d of 0.67) and updating normal models from summary statistics
  via normal, chi-square, and Student’s t likelihoods that scale without
  underflow to 409,129 BRFSS adult heights. <!-- 13 -->
- *Survival Analysis* (“survival-analysis”). Chapter 14: Weibull and
  gamma survival models on two-dimensional grids, right-censored and
  interval-censored likelihoods, and posterior predictive exceedance
  distributions. <!-- 14 -->
- *Mark and Recapture* (“mark-and-recapture”). Chapter 15:
  hypergeometric and multinomial capture-recapture models on Bayesian
  grids. The first topic estimates a grizzly bear population from two
  DNA hair-snag sessions (23 bears, then 19 with 4 recaptures), showing
  that modeling detection probability explicitly lowers the posterior
  mean from 173.8 to 138.8 bears and narrows the 90% credible interval
  from 77-363 to 68-277. The second extends the Lincoln index to a
  three-parameter grid (166,464 triplets) for two software testers who
  find 20 and 15 bugs with 3 in common, finding that unknown tester
  skill widens the 90% credible interval from 77-127 to 52-207 bugs
  (mean 105.8). <!-- 15 -->
- *Logistic Regression* (“logistic-regression”). Chapter 16: Bayes’s
  Rule on the log-odds scale and Bayesian logistic regression on a
  two-dimensional grid for 23 pre-Challenger Space Shuttle launches,
  where every flight below 65°F suffered O-ring damage, followed by
  transforming marginal posteriors into probabilities and likelihood
  ratios (finding a 99.9% probability that warmer temperatures lower
  risk) and simulating posterior predictive curves that put O-ring
  failure probability at Challenger’s 31°F launch morning above 99.9%
  with a 90% credible band from 96.7% to 100%. <!-- 16 -->
- *Regression* (“regression”). Chapter 17: three-parameter Bayesian
  linear regression over slope, intercept, and residual standard
  deviation on a 64,821-cell grid. The first topic aggregates 52 years
  of Blue Hill Observatory snowfall in Norfolk County, Massachusetts,
  finding a +5.1-inch-per-decade rise (90% credible interval +1.0 to
  +9.0 in/decade) with only a 1.8% chance of decline, while the second
  fits post-1970 men’s marathon world record speeds and projects a
  median sub-two-hour official record in 2036 (90% predictive interval
  2030 to 2042). <!-- 17 -->
- *Conjugate Priors* (“conjugate-priors”). Chapter 18: exact
  gamma-Poisson, gamma-exponential, and beta-binomial updates matched to
  machine precision against World Cup and Euro grids, then comparing
  online sellers with 10, 50, and 200 reviews under Beta(8, 2) and
  Beta(0.7, 0.5) priors; then the multinomial likelihood and Dirichlet
  conjugate prior on a wildlife preserve tour of 3 lions, 2 tigers, and
  1 bear, finding a 2/9 bear probability with marginal beta
  distributions and normalized gamma draws. <!-- 18 -->
- *MCMC* (“mcmc”). Chapter 19: why discrete grids explode past three
  parameters ($50^6 = 15.6$ billion points), building a random-walk
  Metropolis sampler in R with prior predictive checks and multi-chain
  diagnostics verified against exact World Cup Gamma-Poisson and
  four-parameter DRP classroom posteriors; then fitting a six-parameter
  standardized Bayesian multiple regression to 153 countries in the 2020
  World Happiness Report, where GDP, social support, life expectancy,
  and personal freedom drive national life satisfaction while generosity
  overlaps zero. <!-- 19 -->
- *Approximate Bayesian Computation* (“approximate-bayesian-comp”).
  Chapter 20: forward stochastic simulation and likelihood-free
  inference when analytical likelihoods are impractical. One topic
  simulates 101 kidney tumor growth paths from Zhang et al.’s serial CT
  doubling rates, finding a median age of 22.1 years (90% CI 13.6 to
  32.3) for a 15 cm tumor so every path predates a veteran’s 9-year
  retirement gap, and 96% still do if flattened to a 6 cm sphere. The
  other models three 1:10 brewer’s yeast dilutions and a 0.0001 mL
  hemocytometer chamber, where binomial likelihood-weighted ABC boosts
  233 exact 49-cell matches to 5,161 effective draws and estimates 2.28
  billion cells/mL (90% CI 1.85 to 2.71). <!-- 20 -->
