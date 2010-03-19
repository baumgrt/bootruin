\name{rpdataboot}
\alias{rpdataboot}
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
rpdataboot(x, b, method = c("nonp", "exp", "lnorm"))
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{b}{
%%     ~~Describe \code{b} here~~
}
  \item{method}{
%%     ~~Describe \code{method} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
%%  ~~who you are~~
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or do  help(data=index)  for the standard data sets.

## The function is currently defined as
function(x, b, method = c("nonp", "exp", "lnorm")){
    stopifnot(is.numeric(x), is.numeric(b), is.character(method))

    method <- match.arg(method)

    x <- as.matrix(x)
    dx <- dim(x)
    xbad <- is.na(x) | is.nan(x) | is.infinite(x)
    is.na(x) <- xbad

    x.boot <- switch(
        method,
        nonp = apply(
            X = array(x, dim = c(dx, b)),
            MARGIN = c(2, 3),
            FUN = function(arg){
                ok.arg <- !is.na(arg)
                arg[ok.arg] <- sample(x = arg[ok.arg], size = sum(ok.arg), replace = TRUE)
                return(arg)
            }
        ),
        exp = array(
            data = rexp(
                n = prod(dx, b),
                rate = rep(1 / colMeans(x, na.rm = TRUE), times = b, each = dx[1])),
            dim = c(dx, b)
        ),
        lnorm = array(
            data = rlnorm(
                n = prod(dx, b),
                meanlog = rep(colMeans(lx <- log(x), na.rm = TRUE), times = b, each = dx[1]),
                sdlog = rep(sd(lx, na.rm = TRUE), times = b, each = dx[1])
            ),
            dim = c(dx, b)
        )
    )

    is.na(x.boot) <- array(xbad, dim = c(dx, b))
    return(x.boot)
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
