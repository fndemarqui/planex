test_that("perm.test default: p-value is never zero and is bounded by 1/(nsim + 1)", {
  nsim <- 200
  x <- c(10, 11, 12, 13, 14)
  y <- c(100, 101, 102, 103, 104)
  for (alt in c("two.sided", "less", "greater")) {
    perm <- perm.test(x, y, nsim = nsim, seed = 1, alternative = alt)
    expect_gt(perm$pvalor, 0)
    expect_lte(perm$pvalor, 1)
    expect_gte(perm$pvalor, 1 / (nsim + 1))
  }
})

test_that("perm.test formula: p-value is never zero", {
  nsim <- 200
  d <- data.frame(
    y = c(10, 11, 12, 13, 14, 100, 101, 102, 103, 104),
    g = rep(c("a", "b"), each = 5)
  )
  for (alt in c("two.sided", "less", "greater")) {
    perm <- perm.test(y ~ g, data = d, nsim = nsim, seed = 1, alternative = alt)
    expect_gt(perm$pvalor, 0)
    expect_gte(perm$pvalor, 1 / (nsim + 1))
  }
})

test_that("perm.test lm: p-values are never zero", {
  nsim <- 200
  d <- data.frame(
    y = c(10, 11, 12, 13, 14, 100, 101, 102, 103, 104),
    g = factor(rep(c("a", "b"), each = 5))
  )
  perm <- perm.test(lm(y ~ g, data = d), nsim = nsim, seed = 1)
  expect_true(all(perm$pvalor > 0))
  expect_true(all(perm$pvalor >= 1 / (nsim + 1)))
})
