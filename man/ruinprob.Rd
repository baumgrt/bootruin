\name{ruinprob}
\alias{ruinprob}
\title{The probability of ruin in the classical risk process}

\description{
This function calculates or estimates the probability of ruin in the classical (compund Poisson)
risk process using several different methods.
}

\usage{
ruinprob(x, param.list, compmethod = c("dg", "exp"), flmethod = c("nonp", "exp", "lnorm", "custom"), reserve, loading, fl = NA, interval = 0.5, ...)
}

\arguments{
    \item{x}{A vector, matrix or array of individual claims}
    \item{param.list}{A list of parameters, it might contain any of the arguments except \code{x} and \code{\dots}}
    \item{compmethod}{Determines the algorithm/method for the computation}
    \item{flmethod}{If \code{compmethod = "dg"}, this parameter determines what cumulative
    probability distribution is used for the increments of the running maximum of the aggregate loss
    process, see also Details and References}
    \item{reserve}{The initial surplus}
    \item{loading}{The relative security loading}
    \item{fl}{A custom cumulative probability distribution for the maximal ladder heights. This needs only to
    be specified if \code{flmethod = "custom"}.
    \item{interval}{The precision (interval width for the discretization) used if \code{compmethod = "dg"},
    see Details and References}
    \item{\dots}{Additional arguments that might be passed on to \code{fl}}
}

\details{
The classical risk process, also called Cramér-Lundberg risk process, is a stochastic model for an
insurer's surplus over time, given by \deqn{Y_{t} = r_{0} + ct - Z_{t},}{Y_t = r_0 + ct - Z_t,}
where \eqn{t\geq0}{t >= 0} and where \eqn{Z_{t}}{Z_t} is a compund Poisson process.

This function calculates, approximates or estimates (depending on what options are given) the
probability of ruin in the infinite time horizon, i.e. the probability that \eqn{Y_{t}}{Y_t} ever
falls below 0.

Currently there are two options for the \code{compmethod} argument. If \code{compmethod = "exp"},
the claims are assumed to be from an exponential distribution. In that case, the probability of ruin
is given by
\deqn{\frac{1}{1 + \beta} \mathrm{e}^{-\frac{beta}{1+\beta} \frac{r_{0}}{\mu}},}{%
      exp\{-beta * r_0 / (mu (1 + beta))\} / (1 + beta),}
where \eqn{\mu}{mu} is the mean claim size (the mean of \code{x}), \eqn{\beta}{beta} is the relative
security loading, and \eqn{r_{0}}{r_0} is the initial surplus.

For \code{compmethod = "dg"}, the recursive algorithm of Dufresne and Gerber is used.  In this case,
parameter \code{flmethod} determines what cumulative distribution function is used in the
discretization. The choices are either a non-parametric estimator, parametric estimators for
exponential or log-normal claims, or a user-supplied function (with the argument \code{fl}).  See
the Reference for more details on how this algorithm works.
}

\value{
The estimated or calculated probability of ruin. The shape and dimension of the output depends on
the specifics of the claim data \code{x}. If \code{x} is a vector, the output is a single numeric
value. In general, the dimension of the output is one less than that of \code{x}. More precisely, if
\code{x} is an array, then the output value is an array of dimension \code{dim(x)[-1]}, see Note.
}

\references{
Dufresne, F. and Gerber, H.-U. (1989) \emph{Three Methods to Calculate the Probability of Ruin}.
ASTIN Bulletin \bold{19}(1), pp. 71-90.

Baumgartner, B. and Gatto, R. (2010) \emph{A Bootstrap Test for the Probability of Ruin in the
Compound Poisson Risk Process}. ASTIN Bulletin, \bold{40}(1), to appear.
}

\note{
If \code{x} is an array rather than a vector, the function act as if it was called through
\code{\link[base]{apply}} with \code{MARGIN = 2:length(dim(x))}

If an option is given both explicitly and as part of the \code{param.list} argument, then the value
given explicitly takes precedence. This way the parameter list, saved as a variable, can be reused,
but modifications of one or more parameter values are still possible.
}

\seealso{
See \code{\link{rpjack}} for the approximation of the standard error of estimator described here,
\code{\link{rpteststat}} for building a test statistic, and \code{\link{rppvalue}} for computing
p-values.
}

\examples{
# Claims have an exponential distribution with mean 10
x <- rexp(10, 0.1)
print(x)

# The estimated probability of ruin
ruinprob(x, reserve = 100, loading = 0.2, interval = 0.25)

# The true probability of ruin of the risk process
ruinprob(10, reserve = 100, loading = 0.2, flmethod = 'exp', compmethod = 'exp')
}

\keyword{math}
\keyword{nonparametric}
