#' Tutorials for Think Bayes, in R
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Think Bayes* (2nd edition) by Allen B. Downey. Tutorials are built with
#' the learnr2 package: Quarto documents rendered to static web pages.
#' Students do the work in their own `analysis.qmd`, using AI, and submit
#' evidence of each step.
#'
#' @description
#' The think.bayes package provides interactive tutorials on Bayesian probability, grid approximation, conjugate priors, hierarchical and regression models, survival analysis, MCMC, and Approximate Bayesian Computation, done in R.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Probability} (probability): Chapter 1 --- Linda the Banker, conjunction, conditional probability, the multiplication rule, Bayes's Theorem, and the law of total probability in the General Social Survey
#'   \item \strong{Bayes's Theorem} (bayes-theorem): Chapter 2 --- diachronic Bayes, Bayes tables, the Cookie and M&M problems, sequential dice updating, and the Monty Hall problem under host bias
#'   \item \strong{Distributions} (distributions): Chapter 3 --- discrete probability mass functions as tibbles, sequential updates for cookies and dice, the 101 Bowls problem and MAP, sampling without replacement, and uniform versus triangle priors
#'   \item \strong{Estimating Proportions} (estimating-proportions): Chapter 4 --- the Euro problem, the binomial distribution, uniform and triangle priors, posterior MAP, mean, median, and credible intervals, swamping the priors, and noisy measurements
#'   \item \strong{Estimating Counts} (estimating-counts): Chapter 5 --- the train problem, prior sensitivity, power-law priors, quantiles and credible intervals, the German tank problem, informative priors, and Bayesian versus classical unbiased estimators
#'   \item \strong{Odds and Addends} (odds-and-addends): Chapter 6 --- odds, Bayes's Rule, Bayes factors and Oliver's Blood, sequential log-odds updates, distributions of sums, and forward and inverse inference on gluten sensitivity
#'   \item \strong{Minimum, Maximum, and Mixture} (minimum-maximum-mixture): Chapter 7 --- cumulative distribution functions, quantiles, distributions of maxima and minima, finite mixtures, and Bayesian posterior predictive distributions
#'   \item \strong{Poisson Processes} (poisson-processes): Chapter 8 --- Poisson processes, exponential inter-arrival times, gamma priors and conjugate updates, probability of superiority, posterior predictive Poisson mixtures
#'   \item \strong{Decision Analysis} (decision-analysis): Chapter 9 --- kernel density priors, normal error models, posterior updating, win-probability maximization, and expected-gain bidding on The Price Is Right Showcases
#'   \item \strong{Testing} (testing): Chapter 10 --- Bayesian hypothesis testing, marginal likelihoods, Bayes factors, prior sensitivity on the Euro problem, multi-armed bandits, exploration versus exploitation, and Thompson sampling
#'   \item \strong{Comparison} (comparison): Chapter 11 --- two-dimensional joint grid distributions, binary and logistic comparison likelihoods, marginal and conditional posteriors, height comparisons, and Bayesian Elo chess rating updates
#'   \item \strong{Classification} (classification): Chapter 12 --- Gaussian likelihoods, naive Bayesian classification, empirical CDFs, covariance matrices, correlated bivariate and multivariate normal classifiers, and independence overconfidence
#'   \item \strong{Inference} (inference): Chapter 13 --- joint two-dimensional priors and posteriors for normal parameters, marginal posteriors, posterior distributions of group differences, Cohen's effect size, Basu's theorem, and normal, chi-square, and Student's t updates from summary statistics
#'   \item \strong{Survival Analysis} (survival-analysis): Chapter 14 --- Weibull and gamma survival models on two-dimensional grids, right-censored and interval-censored likelihoods, and posterior predictive exceedance distributions.
#'   \item \strong{Mark and Recapture} (mark-and-recapture): Chapter 15 --- hypergeometric sampling without replacement, multinomial capture histories, two-parameter grizzly bear capture-recapture, the Lincoln index, three-parameter joint grids, and credible interval sensitivity
#'   \item \strong{Logistic Regression} (logistic-regression): Chapter 16 --- log odds, inverse-logit transformation, two-dimensional grid Bayesian logistic regression, Empirical Bayes bounds, transforming marginal distributions, and Space Shuttle Challenger O-ring failure predictions
#'   \item \strong{Regression} (regression): Chapter 17 --- three-parameter Bayesian linear regression on a grid, centering predictors, marginalizing nuisance sigma, Norfolk County snowfall trends, and posterior predictive forecasts for a two-hour marathon
#'   \item \strong{Conjugate Priors} (conjugate-priors): Chapter 18 --- gamma-Poisson, gamma-exponential, beta-binomial, and Dirichlet-multinomial conjugate updates, marginal beta distributions, comparing online sellers and species prevalences
#'   \item \strong{MCMC} (mcmc): Chapter 19 --- the curse of dimensionality, prior and posterior predictive checks, random-walk Metropolis sampling, multi-chain diagnostics, and standardized Bayesian multiple regression
#'   \item \strong{Approximate Bayesian Computation} (approximate-bayesian-comp): Chapter 20 --- reciprocal doubling time, stochastic tumor-growth simulation, implicit joint distributions, hierarchical dilution error, rejection ABC, tolerance thresholds, likelihood-weighted ABC
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "think.bayes")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
