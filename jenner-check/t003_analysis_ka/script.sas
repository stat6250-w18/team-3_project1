/* mock_matches_raw: fabricated inline data matching the real T20 Matches.xlsx
   schema (match_id, series_id, match_details, result, scores, date, venue,
   round, home, away, winner, win_by_runs, win_by_wickets, balls_remaining,
   innings1, innings1_runs, innings1_wickets, innings1_overs_batted,
   innings1_overs, innings2, innings2_runs, innings2_wickets,
   innings2_overs_batted, innings2_overs, D_L_method, target).
   Column names and value shapes mirror the repo's real Kaggle T20 dataset;
   values here are fabricated, not the real match records. */
data matches_raw;
    length match_details result scores venue round home away winner
           innings1 innings2 D_L_method $60;
    infile datalines dsd dlm='|' missover;
    input match_id series_id match_details :$60. result :$60. scores :$60.
          date :mmddyy10. venue :$30. round :$30. home :$20. away :$20.
          winner :$20. win_by_runs win_by_wickets balls_remaining
          innings1 :$20. innings1_runs innings1_wickets innings1_overs_batted
          innings1_overs innings2 :$20. innings2_runs innings2_wickets
          innings2_overs_batted innings2_overs D_L_method :$3. target;
    format date mmddyy10.;
    datalines;
304744|124121|North Group:Durham v Notts|Durham won by 6 wickets|Notts 157/7|06/13/2003|Chester-le-Street|North Group|Durham|Nottinghamshire|Durham|0|6|5|Nottinghamshire|157|7|20|20|Durham|160|4|19.1|20|N|158
304745|124121|South Group:Hampshire v Sussex|Hampshire won by 5 runs|Hampshire 153|06/13/2003|Southampton|South Group|Hampshire|Sussex|Hampshire|5|0|0|Hampshire|153|10|19.4|20|Sussex|148|7|20|20|N|154
304746|124121|Midlands Group:Somerset v Warks|Warwickshire won by 19 runs|Warks 188/7|06/13/2003|Taunton|Midlands Group|Somerset|Warwickshire|Warwickshire|19|0|0|Warwickshire|188|7|20|20|Somerset|169|10|20|20|N|189
304747|124121|South Group:Surrey v Middlesex|Surrey won by 4 wickets|Middlesex 155|06/13/2003|The Oval|South Group|Surrey|Middlesex|Surrey|0|4|4|Middlesex|155|10|20|20|Surrey|158|6|19.2|20|N|156
304748|124121|Midlands Group:Worcs v Northants|Worcestershire won by 1 wicket|Northants 150/9|06/13/2003|Worcester|Midlands Group|Worcestershire|Northamptonshire|Worcestershire|0|1|2|Northamptonshire|150|9|20|20|Worcestershire|151|9|19.4|20|N|151
304749|124122|Midlands Group:Gloucs v Worcs|Gloucestershire won by 4 wickets|Worcs 122|06/14/2003|Bristol|Midlands Group|Gloucestershire|Worcestershire|Gloucestershire|0|4|5|Worcestershire|122|10|19.5|20|Gloucestershire|126|6|19.1|20|N|123
304750|124122|South Group:Surrey v Essex|Surrey won by 44 runs|Surrey 182/9|06/14/2003|East Molesey|South Group|Surrey|Essex|Surrey|44|0|0|Surrey|182|9|20|20|Essex|138|10|18.5|20|N|183
304751|124122|North Group:Yorkshire v Derbys|Yorkshire won by 3 wickets|Derbys 145|06/14/2003|Leeds|North Group|Yorkshire|Derbyshire|Yorkshire|0|3|8|Derbyshire|145|10|19.3|20|Yorkshire|148|7|19.2|20|N|146
304752|124122|North Group:Durham v Lancashire|Durham won by 9 runs|Durham 175/6|06/15/2003|Chester-le-Street|North Group|Durham|Lancashire|Durham|9|0|0|Durham|175|6|20|20|Lancashire|166|8|20|20|N|176
304753|124122|South Group:Hampshire v Kent|Kent won by 6 wickets|Hampshire 140|06/15/2003|Southampton|South Group|Hampshire|Kent|Kent|0|6|10|Hampshire|140|9|20|20|Kent|141|4|18.4|20|N|141
304754|124123|Midlands Group:Warks v Somerset|Somerset won by 22 runs|Somerset 199/4|06/16/2003|Edgbaston|Midlands Group|Warwickshire|Somerset|Somerset|22|0|0|Warwickshire|177|9|20|20|Somerset|199|4|20|20|N|178
304755|124123|South Group:Middlesex v Surrey|Middlesex won by 2 wickets|Surrey 160/8|06/16/2003|Lord's|South Group|Middlesex|Surrey|Middlesex|0|2|3|Surrey|160|8|20|20|Middlesex|161|8|19.5|20|N|161
304756|124123|North Group:Derbyshire v Durham|Durham won by 30 runs|Durham 190/5|06/17/2003|Derby|North Group|Derbyshire|Durham|Durham|30|0|0|Durham|190|5|20|20|Derbyshire|160|10|19.1|20|Y|191
304757|124123|Midlands Group:Northants v Gloucs|Gloucestershire won by 5 wickets|Northants 130|06/17/2003|Northampton|Midlands Group|Northamptonshire|Gloucestershire|Gloucestershire|0|5|12|Northamptonshire|130|10|18.5|20|Gloucestershire|132|5|17.4|20|N|131
304758|124123|South Group:Essex v Hampshire|Essex won by 15 runs|Essex 168/6|06/18/2003|Chelmsford|South Group|Essex|Hampshire|Essex|15|0|0|Essex|168|6|20|20|Hampshire|153|9|20|20|N|169
304759|124124|North Group:Lancashire v Yorkshire|Lancashire won by 7 wickets|Yorkshire 149|06/18/2003|Manchester|North Group|Lancashire|Yorkshire|Lancashire|0|7|9|Yorkshire|149|9|20|20|Lancashire|150|3|18.3|20|N|150
304760|124124|Midlands Group:Somerset v Worcs|Somerset won by 8 wickets|Worcs 133|06/19/2003|Taunton|Midlands Group|Somerset|Worcestershire|Somerset|0|8|18|Worcestershire|133|10|19.4|20|Somerset|134|2|16.5|20|N|134
304761|124124|South Group:Kent v Middlesex|Kent won by 12 runs|Kent 172/5|06/19/2003|Canterbury|South Group|Kent|Middlesex|Kent|12|0|0|Kent|172|5|20|20|Middlesex|160|8|20|20|N|173
304762|124124|North Group:Durham v Derbyshire|Durham won by 5 wickets|Derbys 138|06/20/2003|Chester-le-Street|North Group|Durham|Derbyshire|Durham|0|5|6|Derbyshire|138|10|19.2|20|Durham|140|5|18.5|20|N|139
304763|124124|South Group:Surrey v Hampshire|Surrey won by 6 wickets|Hampshire 145/9|06/20/2003|The Oval|South Group|Surrey|Hampshire|Surrey|0|6|8|Hampshire|145|9|20|20|Surrey|148|4|19.1|20|N|146
;
run;

/* --- below: adapted from STAT6250-01_w18-team-3_project1_data_preparation.sas ---
   The %loadDataIfNotAlreadyAvailable macro (PROC HTTP + PROC IMPORT over the
   wire) is replaced by the inline matches_raw dataset above; everything from
   the duplicate check onward is the team's original logic, unmodified. */

* check raw dataset for duplicates with respect to its primary key;
proc sort
        nodupkey
        data=matches_raw
        dupout=matches_raw_dups
        out=_null_
    ;
    by
        match_id
    ;
run;


* build analytic dataset from cricket match dataset with the least number of 
columns and minimal cleaning/transformation needed to address research 
questions in corresponding data-analysis files;
data matches_analytic_file;
    retain
        home
        away
        winner
        win_by_runs
        innings1
    ;
    keep
        home
        away
        winner
        win_by_runs
        innings1
    ;
    set matches_raw;
run;

proc print data=matches_analytic_file (obs=5);
run;

* Use PROC FREQ and output a table with counts for winning matches of each team,
and use PROC SORT to sort from most wins to least wins by teams;
proc freq data=matches_analytic_file;
tables winner / out=sort_winner noprint;
run;
proc sort data=sort_winner;
    by descending count;
run;


* Use PROC FREQ nd output a table with counts for the times of each team that 
is being home/away, and use PROC SORT to sort from the most to least by teams,
and created new dataset for each;
proc freq data=matches_analytic_file;
    tables home / out=sort_home noprint;
run;

proc sort data=sort_home;
    by descending count;
run;


proc freq data= matches_analytic_file;
    tables away / out=sort_away noprint;
run;


proc sort data=sort_away;
    by descending count;
run;

data matches_raw_q2;
set matches_raw;
if winner=innings1 then inning1_winner=1 ;else inning1_winner=0;
if winner=innings2 then inning2_winner=1 ;else inning2_winner=0;
run;

/* Rename the three new created datasets, so that we have counts for each team
that wins the game; being home team in a match; and being away in a match as a 
variable. The idea is to change the original home/away/winner varaibles from
categorical to a frequency table-like;
*/
data new_sort_home(rename=(home=team count=home));
    set sort_home;
run;

data new_sort_away(rename=(away=team count=away));
    set sort_away;
run;

data new_sort_winner(rename=(winner=team count=winner));
    set sort_winner;
run;

* Merge 2 new datasets using PROC SQL, and defined a new variable called
total_match which stands for the number of matches a team had in 2017;

proc sql noprint;
     create table total_match as
     select L.team as home_team, L.home,
            R.team as away_team, R.away
     from new_sort_home L
     inner join new_sort_away R
     on L.team=R.team;
quit;

data home_away; set total_match;
    total_match = home + away;
run;
proc sort data=home_away;
    by descending total_match;
run;


* Merge the new created sort_winner dataset into the previous merged dataset
in order to create a new variable called winning_rate;
proc sql noprint;
     create table match_info as
     select L.*, R.*
     from home_away L
     join new_sort_winner R
     on L.home_team=R.team;
quit;
data question3; set match_info;
    winning_rate=winner / total_match;
run;
proc sort data=question3;
    by descending winning_rate;
run;
data question3_1;
    set question3;
    keep team percent winning_rate;
run;

* Use DATA Step to create a new dataset to produce a frequency table for each
team of winning a match as home;
data question2; set matches_analytic_file;
    if winner = home then
    home_win = 'Y';
    else 
    home_win="N";
    keep home away winner home_win;
run;



* 
Use PROC MEANS to compute the mean of win_by_run for winner, and output the 
results to a temporary dataset, and use PROC SORT to extract and sort just the 
means the temporary dateset.
;
proc means
        mean
        noprint
        data=matches_analytic_file
    ;
    class
        winner
    ;
    var
        win_by_runs
    ;
    output
        out=matches_analytic_file_temp
    ;
run;

proc sort
        data=matches_analytic_file_temp(where=(_STAT_="MEAN"))
    ;
    by
        descending win_by_runs
    ;
run;

proc print data=sort_winner;
run;
proc print data=question3_1;
run;

/* --- below: adapted from STAT6250-01_w18-team-3_project1_data_analysis_by_KA.sas ---
   The original %include of the data-prep file is replaced by inlining that
   file's logic above (same substitution as t001_data_prep); the analysis
   below is the team's original code, unmodified (note: the source uses the
   SAS-mangled column name D_L_method for the sheet's "D/L_method" header). */

title1 
'Research Question: Which teams have scored highest? ?'
;
    
title2 
'Rationale: This would help determine the ranking of teams in terms of strike rate in matches '
;

footnote1
'Based on the output, most of the teams scoring such high runs have lost a very few wickets in the whole innings.'
;

footnote2
'Moreover, it is observed that they have played all the overs with none left to spare.'
;

footnote3
'In general, the margin of difference in the win is very large.'
;

proc sort data=matches_raw out=matches_raw_i1_sorted;
    by descending innings1_runs;
run;

proc sort data=matches_raw out=matches_raw_i2_sorted;
    by descending innings2_runs;
run;


proc print data=matches_raw_i1_sorted (obs=10);
    var
        match_details 		
	winner 		
	innings1 			    
	innings1_runs ;
run;



proc print data=matches_raw_i2_sorted (obs=10);
    var
        match_details
	winner
	innings2
	innings2_runs
    ;
run;
title;
footnote;


title1 
'Research Question: What are win/lose statistics for teams batting in 1st and 2nd innings? '
;
    
title2  
'Rationale: This can help decide the win/loss rate of a team and decide their rankings.'
;

footnote1
'Based on the calculations, the team can decide whether to bowl/bat first
 depending on their track record and increase their chances of winning.'
;

footnote2
'The team can devise a strategy to defeat the opponent based on the choice of play.'
;

footnote3
"In addition, more analysis is needed into the players and their play statistics."
;

proc sql;
	select count(inning1_winner) as Count1 
	from matches_raw_q2 where inning1_winner=1;
quit;


proc sql;
	select count(inning2_winner) as Count2 
	from matches_raw_q2 where inning2_winner=1;
quit;

title;
footnote;

title1 
'Research Question: How many matches were improvised by D/L method?'
;
     
title2 
'Rationale: Use optimal venues and dates to fix matches so as to avoid sudden changes in weather resulting in implementation of D/L method '
;

footnote1
'Based on the data,the team can change its strategy to meet the new target(runs and overs considered) by changing its lineup.';

footnote2
'However, this analysis does not yield complete inference of conditions on application of D/L method. '
;

footnote3
'In addition, more analysis is needed into the players and their play statistics.'
;

proc sql;
	select count(*),D_L_method
	from matches_raw group by D_L_method;
quit;

run;
title;
footnote;
