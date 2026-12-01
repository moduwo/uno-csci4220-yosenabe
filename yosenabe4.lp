%% Your code here


% A number can move horizontally to next gray area
candidate(X,Y,XX,YY) :-
    number(X,Y,_),
    area(XX,YY,_),
    X = XX,
    Y != YY.

% A number can move vertically to next gray area
candidate(X,Y,XX,YY) :-
    number(X,Y,_),
    area(XX,YY,_),
    Y = YY,
    X != XX.

% Each number must choose exactly one destination.
1 { target(X,Y,XX,YY) : candidate(X,Y,XX,YY) } 1 :-
    number(X,Y,_).

%Exactly one number moved inside each area

:- area(_,_,A), not 1 {target(X, Y, XX,YY) : area(XX, YY,A)}.


% No overlapping paths for moved numbers

% Horizontal cell moving to the right
path(X,Y,XX,YY,X,C) :-
    target(X,Y,XX,YY),
    X = XX,
    cell(X,C),
    C >= Y,
    C <= YY.

% Horizontal cell moving to the left
path(X,Y,XX,YY,X,C) :-
    target(X,Y,XX,YY),
    X = XX,
    cell(X,C),
    C >= YY,
    C <= Y.

% Vertical cell moving downward
path(X,Y,XX,YY,R,Y) :-
    target(X,Y,XX,YY),
    Y = YY,
    cell(R,Y),
    R >= X,
    R <= XX.

% Vertical cell moving upward
path(X,Y,XX,YY,R,Y) :-
    target(X,Y,XX,YY),
    Y = YY,
    cell(R,Y),
    R >= XX,
    R <= X.

% Two numbers cannot be in the same cell
:- path(X1,Y1,XX1,YY1,R,C),
   path(X2,Y2,XX2,YY2,R,C),
   X1 < X2.

:- path(X1,Y1,XX1,YY1,R,C),
   path(X2,Y2,XX2,YY2,R,C),
   X1 = X2,
   Y1 < Y2.

% If number is moved into goal area then the sum of numbers must equal
% the goal value

:- goal(A,G),
    G != #sum{V,X,Y : target(X,Y,XX,YY), number(X,Y,V), area(XX,YY,A)}.


#show target/4.