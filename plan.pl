% plan/1 - main predicate
plan(plan(Morning, Evening, Night)) :-
    findall(E, employee(E), AllEmployees),
    findall(W, workstation(W,_,_), AllWorkstations),
    length(AllEmployees, TotalEmps),
    active_ws(morning, AllWorkstations, MWS),
    active_ws(evening, AllWorkstations, EWS),
    active_ws(night,   AllWorkstations, NWS),
    % Choose count of employees per workstation
    ws_counts(MWS, MCounts, MSum),
    ws_counts(EWS, ECounts, ESum),
    ws_counts(NWS, NCounts, NSum),
    TotalEmps is MSum + ESum + NSum,
    % Fill shifts with employees
    fill_shift(morning, MWS, MCounts, AllEmployees, Morning, Rest1),
    fill_shift(evening, EWS, ECounts, Rest1,        Evening, Rest2),
    fill_shift(night,   NWS, NCounts, Rest2,        Night,   []).

% active_ws/3 - workstations active in a shift
active_ws(Shift, AllWS, Active) :-
    findall(W, (member(W, AllWS), \+ workstation_idle(W, Shift)), Active).

% ws_counts/3 - pick a count for each workstation between min and max
ws_counts([], [], 0).
ws_counts([W|Ws], [C|Cs], Total) :-
    workstation(W, Min, Max),
    between(Min, Max, C),
    ws_counts(Ws, Cs, Rest),
    Total is C + Rest.

% fill_shift/6 - fill workstations for a shift, consuming employees from pool
fill_shift(_, [], [], Remaining, [], Remaining).
fill_shift(Shift, [W|Ws], [C|Cs], Employees, [workstation(W,Assigned)|Rest], Remaining) :-
    select_n(C, Shift, W, Employees, Assigned, LeftOver),
    fill_shift(Shift, Ws, Cs, LeftOver, Rest, Remaining).

% select_n/6 - select exactly N valid employees for this shift+workstation
select_n(0, _, _, Remaining, [], Remaining).
select_n(N, Shift, W, Employees, [E|Assigned], Remaining) :-
    N > 0,
    select(E, Employees, Rest),
    \+ avoid_shift(E, Shift),
    \+ avoid_workstation(E, W),
    N1 is N - 1,
    select_n(N1, Shift, W, Rest, Assigned, Remaining).