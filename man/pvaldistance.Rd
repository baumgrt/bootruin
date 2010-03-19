\name{pvaldistance}
\alias{pvaldistance}
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
pvaldistance(x, method = c("ks", "cvm"), dist.to = c("uniform"))
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{method}{
%%     ~~Describe \code{method} here~~
}
  \item{dist.to}{
%%     ~~Describe \code{dist.to} here~~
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
function(x, method = c("ks", "cvm"), dist.to = c("uniform")){
    stopifnot(is.numeric(x), is.character(method), is.character(dist.to))

    method <- match.arg(method)
    dist.to <- match.arg(dist.to)

    if(dist.to == "uniform"){
        x <- sort(as.vector(x))
        num <- length(x)

        switch(method,
            ks = max(abs(sweep(
                x = cbind(c(0, x), c(x, 1)),
                MARGIN = 1,
                STATS = seq(0, 1, 1/num)
            ))),
            cvm = sum(((1:num)/num - 1/(2*num) - x)^2) + 1/(12*num)
        )
    } else {
        NA
    }
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
