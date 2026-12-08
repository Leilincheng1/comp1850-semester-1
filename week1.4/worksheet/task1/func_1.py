
def func_1(lst_value): 
    ''' 
    Return the arithmetic mean of a non-empty sequence of numbers.
    ''' 

    total = 0
    num_of_value = len(lst_value) 
    for value in lst_value: 
        total += value
    return total / num_of_value