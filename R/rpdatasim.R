rpdatasim <- function(n, replications, rdist, ...){
    stopifnot(is.function(rdist), is.numeric(observations), is.numeric(replications))
    matrix(data = rdist(observations * replications, ...), nrow = observations, ncol = replications)
}
