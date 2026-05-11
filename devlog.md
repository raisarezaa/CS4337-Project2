## 2026-05-04 12:05 AM

Project is a Prolog scheduler. Need to implement plan/1 that assigns 
employees to workstations across morning/evening/night shifts. Must satisfy 
min/max employee counts, avoid_workstation, and avoid_shift constraints.

Plan: Get git/devlog set up tonight. Main coding Monday after reviewing 
Prolog backtracking and findall.

## 2026-05-05 6:30 PM

Read through all sample inputs and outputs.I now know plan/1 returns 
plan(Morning, Evening, Night) where each shift is a list of
workstation(W, Employees). Every employee must appear exactly once.
Constraints: avoid_shift, avoid_workstation, min/max per workstation, no idle
workstations in schedule.

Plan for this session: implement plan/1 and helper predicates in plan.pl.

## 2026-05-10 5:43 PM

Finished implementing plan.pl today and wrote 5 predicates.

The hardest part was figuring out why it kept timing out. My first approach
tried assigning employees to shifts one by one, fixed it by deciding how many employees 
go to each workstation first.

## 2026-05-10 8:04 PM

Finished the project. plan.pl is complete and tested against all 5 sample 
inputs. Example 2 correctly returns false. All others find a valid plan.
Added README. Going to zip and submit now.
