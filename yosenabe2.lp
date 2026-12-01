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

#show target/4.