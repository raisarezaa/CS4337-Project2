# CS4337 Project 2 - Work Schedule Planner

## Files
- plan.pl: Contains the implementation of plan/1 and all helper predicates
- devlog.md: Development log tracking progress and decisions

## How to Run
Load the facts file and plan.pl together in SWI-Prolog:

    swipl facts.pl plan.pl

Then query:

    ?- plan(Plan).

## rUN USING CS1/cs2
load the facts file and plan.pl together in SWI-Prolog:

    swipl facts.pl plan.pl

Then query:

    ?- plan(Plan).

Solution uses a count-first approach, it determines how many employees
go to each workstation before assigning them. plan/1 fails if invaid.
