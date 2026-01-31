% Programming and Errors

translate(1, 'Integer Overflow').
translate(2, 'Division by zero').
translate(3, 'ID Unknown').
translate(X):- translate(X,_).