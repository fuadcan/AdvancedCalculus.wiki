library("plotly")
p <- plot_ly(z = ~volcano) %>% add_surface()
p

library(lattice)
eq<-function(x) {sqrt(x)}
X<-1:1000
xyplot(eq(X)~X,type="l")


fdejong <- function (x, y) {
  return (x^2 + y^2)
}

x <- seq(-10, 10, length= 30)
y <- x
z <- outer(x, y, fdejong)
z[is.na(z)] <- 1
p <- plot_ly(z = ~z) 
p <- add_surface(p)
p



x <- seq(-3, 3, length=20)
y <- x
z <- outer(x, y, function(x,y) cos(x^2 + y^2) / (1 + x^2 + y^2))
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z) 
p <- add_surface(p)
p

x <- seq(-10, 10, length=50)
y <- seq(-10, 10, length=50)
z <- outer(x, y, function(x,y) x^2+4*y^2)
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z) 
p <- add_surface(p)
p


x <- seq(-3, 3, length=20)
y <- x
z <- outer(x, y, function(x,y) sqrt(9-x^2-y^2))
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z) 
p <- add_surface(p)
p


library('plotly')
x <- seq(-3, 3, length=50)
y <- x
z <- outer(x, y, function(x,y) .5*sqrt(36-9*x^2-36*y^2))
z[is.na(z)] <- 0
p <- plot_ly(z = ~z) 
p <- add_surface(p)
p

library('ggplot2')
x <- seq(-3, 3, length=50)
y <- x
z <- outer(x, y, function(x,y) 6-3*x-2*y)
dat <- data.frame(x,y,z)
# z[is.na(z)] <- 0
v <- ggplot(dat, aes(~x, ~y, z=~z))
v + geom_contour()


x <- seq(-10, 10, length = 10)
y <- x
z <- outer(x, y, function(x,y) x*log(y^2-x))
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z, x=~x, y=~y, ) 
p <- add_surface(p)
p

x <- seq(-10, 10, length = 10)
y <- x
z <- outer(x, y, function(x,y) y^2)
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z, x=~x, y=~y) 
p <- add_surface(p)
p



x <- seq(-10, 10, length = 100)
y <- x
z <- outer(x, y, function(x,y) 4*(1-x^2-y^2/9))
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z, x=~x, y=~y) 
p <- add_surface(p)
p


x <- seq(-10, 10, length = 50)
y <- x + 1
dat <- cbind(x,y)
dat <- dat[x<y,]
z <- outer(dat[,1], dat[,2], function(x,y) sqrt(x+y+1)/(x-1))
# z[is.na(z)] <- 0
p <- plot_ly(z = ~z, x=~x, y=~y) 
p <- add_surface(p)
p



z <- c(
  c(8.83,8.89,8.81,8.87,8.9,8.87),
  c(8.89,8.94,8.85,8.94,8.96,8.92),
  c(8.84,8.9,8.82,8.92,8.93,8.91),
  c(8.79,8.85,8.79,8.9,8.94,8.92),
  c(8.79,8.88,8.81,8.9,8.95,8.92),
  c(8.8,8.82,8.78,8.91,8.94,8.92),
  c(8.75,8.78,8.77,8.91,8.95,8.92),
  c(8.8,8.8,8.77,8.91,8.95,8.94),
  c(8.74,8.81,8.76,8.93,8.98,8.99),
  c(8.89,8.99,8.92,9.1,9.13,9.11),
  c(8.97,8.97,8.91,9.09,9.11,9.11),
  c(9.04,9.08,9.05,9.25,9.28,9.27),
  c(9,9.01,9,9.2,9.23,9.2),
  c(8.99,8.99,8.98,9.18,9.2,9.19),
  c(8.93,8.97,8.97,9.18,9.2,9.18)
)
dim(z) <- c(15,6)
z2 <- z + 1
z3 <- z - 1

p <- plot_ly(showscale = FALSE) %>%
  add_surface(z = ~z) %>%
  add_surface(z = ~z2, opacity = 0.98) %>%
  add_surface(z = ~z3, opacity = 0.98)


sc <- function(x) sqrt(1-x^2)                                # semicircle
el <- function(x) 3*sc(abs(x)/7)                             # ellipse
nl <- function(x) (-1) * el(x)                               # negative of el 
sh <- function(x) 4.2 - .5*abs(x) -2.8*sc(.5*abs(x) -.5)     # shoulders
bf <- function(x) sc(abs(2 - abs(x)) - 1) - x^2/11 + .5*abs(x) -3      # bottom
cr  <- data.frame(x = c(0, .5, .8, 1), y = c(1.7, 1.7, 2.6, .9))   # cowl right
cl  <- data.frame(x = -cr$x, y = cr$y)                             # cowl left

plot_create <- function(fun, xmin, xmax){
  rp <- ggplot2::stat_function(fun = fun, xlim = c(xmin,xmax))
  lp <- ggplot2::stat_function(fun = fun, xlim = c(-xmax, -xmin))
  result_plot <- list(left_plot = lp, right_plot = rp)
  return(result_plot)
}


require(ggplot2)

plot_result <- ggplot(data.frame(x = c(-7,7), y=c(-3,3)), aes(x,y))

upper_wing_plot <- plot_create(fun = el, xmin = 3, xmax = 7)
### # lower part of wing
lower_wing_plot <- plot_create(fun = nl, xmin = 4, xmax = 7)
plot_result <- plot_result + upper_wing_plot$left_plot + upper_wing_plot$right_plot +
  lower_wing_plot$left_plot + lower_wing_plot$right_plot
print(plot_result)

sh_plot <- plot_create(fun = sh, xmin = 1, xmax = 3)
plot_result <- plot_result + sh_plot$left_plot + sh_plot$right_plot
print(plot_result)

### # bottom
bt_plot <- plot_create(fun = bf, xmin = 0, xmax = 4)
plot_result <- plot_result + bt_plot$left_plot + bt_plot$right_plot
print(plot_result)

plot_result <- plot_result + geom_path(data = cr)
plot_result <- plot_result + geom_path(data = cl)
print(plot_result)

ggplotly(plot_result)


y <- seq(-3,3,.1)
x <- y^2

plot(x,y)


x <- seq(-3,3,0.01)
y1 <- dnorm(x,0,1)
y2 <- 0.5*dnorm(x,0,1)
plot(x,y1,type="l",bty="L",xlab="X",ylab="dnorm(X)")
points(x,y2,type="l",col="red")
polygon(c(x,x),c(y2,rev(y1)),col="skyblue")
