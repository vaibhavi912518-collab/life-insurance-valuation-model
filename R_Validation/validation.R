# Independent cross-check: recomputes results with loops and compares with the workbook.
# Run from this folder:  Rscript validation.R
ins <- read.csv("assured.csv"); ann <- read.csv("annuitant.csv")
xl  <- read.csv("excel_results.csv")
# Fitted Makeham parameters (Makeham_Model!B3, B4, B6)
A <- 0.000205195557; B <- 10^-4.40196234; cc <- 1.09612162

q_at <- function(age, tab, basis, mult) {
  if (age >= max(tab$Age)) return(1)
  base <- if (basis == "Makeham") 1 - exp(-A - B * cc^age * (cc - 1) / log(cc)) else tab$q[tab$Age == age]
  min(1, mult * base)
}

# Values per 1 over n years from age x
epv <- function(x, n, i, tab, basis, mult) {
  alive <- 1; assurance <- 0; due <- 0; immediate <- 0
  for (k in seq_len(n) - 1) {
    q <- q_at(x + k, tab, basis, mult)
    due       <- due + alive / (1 + i)^k
    assurance <- assurance + alive * q / (1 + i)^(k + 1)
    alive     <- alive * (1 - q)
    immediate <- immediate + alive / (1 + i)^(k + 1)
  }
  list(A = assurance, due = due, imm = immediate)
}

failed <- 0
for (r in seq_len(nrow(xl))) {
  s <- xl[r, ]
  term  <- epv(s$Age, s$Term, s$Rate, ins, s$Basis, s$MortMult)
  whole <- epv(s$Age, max(ins$Age) - s$Age + 1, s$Rate, ins, s$Basis, s$MortMult)
  P <- s$SumAssured * term$A / term$due
  rest <- epv(s$Age + s$Duration, s$Term - s$Duration, s$Rate, ins, s$Basis, s$MortMult)
  n <- if (s$AnnTerm == 0) max(ann$Age) - s$Age + 1 else s$AnnTerm
  an <- epv(s$Age, n, s$Rate, ann, "Table", s$MortMult)
  mine <- c(TermP = P, WholeP = s$SumAssured * whole$A / whole$due,
            Reserve = s$SumAssured * rest$A - P * rest$due,
            AnnImm = s$AnnPay * an$imm, AnnDue = s$AnnPay * an$due)
  diff <- abs(mine - unlist(s[names(mine)]))
  ok <- all(diff <= 0.01)
  if (!ok) failed <- failed + 1
  cat(sprintf("%-12s %s  largest difference = Rs %.8f\n", s$case, if (ok) "PASS" else "FAIL", max(diff)))
}
cat(if (failed == 0) "ALL CASES PASS\n" else "SOME CASES FAIL\n")
