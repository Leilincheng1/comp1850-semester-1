
import matplotlib.pyplot as plt  # import library

x = [ k for k in range(10) ]  # create a range for the data
y = [ k*k for k in x ]      # create a simple function y=x^2

plt.plot(x,y)  # create a 2d plot

plt.xlabel('x')
plt.ylabel('y=x^2')  # annotate

plt.show()  # display

# Test the example as is on the slides
# - Modify the data and the range
# - Plot in different ways
# Read matplotlib documentation
# - Test some other plotting functions

x = list(range(-5, 6))
y = [value ** 2 for value in x]
fig, ax = plt.subplots()
ax.scatter(x, y)
ax.set(xlabel="x", ylabel="x squared", title="Squares on both sides of zero")
ax.annotate("Minimum", xy=(0, 0), xytext=(1, 5), arrowprops={"arrowstyle": "->"})
plt.show()
