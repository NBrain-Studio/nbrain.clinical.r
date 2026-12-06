\name{nbrainclinical}
\alias{angle_vertex_deg}
\alias{clinical_auroc}
\alias{brier_score}
\alias{clinical_ece}
\title{Clinical Cephalometric Geometry and Probability Calibration Metrics}
\description{Deterministic cephalometric vertex angle and clinical probability calibration metrics (AUROC, Brier score, ECE).}
\usage{
angle_vertex_deg(a, v, c_pt)
clinical_auroc(y_true, y_score)
brier_score(y_true, y_prob)
clinical_ece(y_true, y_prob, n_bins = 10L)
}
\arguments{
  \item{a}{Numeric length-2 vector for first landmark.}
  \item{v}{Numeric length-2 vector for vertex landmark.}
  \item{c_pt}{Numeric length-2 vector for second landmark.}
  \item{y_true}{Binary ground-truth vector (0 or 1).}
  \item{y_score}{Predicted numeric scores.}
  \item{y_prob}{Predicted probabilities in [0, 1].}
  \item{n_bins}{Number of calibration bins.}
}
\value{Numeric scalar metric value.}
\examples{
angle_vertex_deg(c(100, 100), c(170, 95), c(178, 155))
clinical_auroc(c(0, 0, 1, 1), c(0.1, 0.3, 0.8, 0.95))
}
