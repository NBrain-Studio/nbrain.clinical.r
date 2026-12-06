angle_vertex_deg <- function(a, v, c_pt) {
  v1 <- a - v
  v2 <- c_pt - v
  n1 <- sqrt(sum(v1 * v1))
  n2 <- sqrt(sum(v2 * v2))
  if (n1 == 0 || n2 == 0) return(0.0)
  cos_val <- max(-1.0, min(1.0, sum(v1 * v2) / (n1 * n2)))
  acos(cos_val) * 180.0 / pi
}

clinical_auroc <- function(y_true, y_score) {
  r <- rank(y_score, ties.method = "average")
  n_pos <- sum(y_true == 1)
  n_neg <- sum(y_true == 0)
  if (n_pos == 0 || n_neg == 0) stop("AUROC requires both positive and negative cases")
  (sum(r[y_true == 1]) - n_pos * (n_pos + 1) / 2) / (n_pos * n_neg)
}

brier_score <- function(y_true, y_prob) {
  mean((y_prob - y_true)^2)
}

clinical_ece <- function(y_true, y_prob, n_bins = 10L) {
  n <- length(y_true)
  ece <- 0.0
  for (b in seq_len(n_bins)) {
    lo <- (b - 1) / n_bins
    hi <- b / n_bins
    idx <- if (b == n_bins) which(y_prob >= lo & y_prob <= hi) else which(y_prob >= lo & y_prob < hi)
    if (length(idx) > 0) {
      ece <- ece + (length(idx) / n) * abs(mean(y_true[idx]) - mean(y_prob[idx]))
    }
  }
  ece
}
