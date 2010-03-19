\name{rpdataconv}
\alias{rpdataconv}
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
rpdataconv(x)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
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
function(x){
    stopifnot(all(sapply(x, is.numeric)))
    if(is.vector(x) && !is.list(x)){
        return(matrix(x, ncol = 1))
    } else {
        if(is.matrix(x)){
            return(x)
        } else {
            x <- lapply(x, as.vector)
            x.len <- sapply(x, length)
            max.len <- max(x.len)
            if(max.len == 1){
                warning("All entries of x have length 1.")
                x <- unlist(unname(x))
                return(matrix(x, nrow = 1))
            } else {
                x.fill <- lapply(max.len - x.len, rep.int, x = NA)
                x <- mapply(FUN = c, x, x.fill)
                return(unname(as.matrix(as.data.frame(x))))
            }
        }
    }
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
