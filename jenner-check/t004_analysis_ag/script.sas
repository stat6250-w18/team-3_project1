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

/* --- below: adapted from STAT6250-01_w18-team-3_project1_data_analysis_by_AG.sas ---
   The original %include of the data-prep file is replaced by inlining that
   file's logic above (same substitution as t001_data_prep); the analysis
   below is the team's original code, unmodified (note: match_id in this
   dataset is lowercase, matching the source's own inconsistent "match_ID"
   casing that SAS resolves case-insensitively). */

title1
'Research Question: Who are the top twenty teams?'
;

title2
'Rationale : This would help us to plan a tournament amongst them to find out the the winner. And also the 20 team statistics would help determine the strategy and statistics of playing the innings to achieve greater wins.'
;
footnote1
'This number will be used to help answer the following three research questions regarding the top twenty .'
;

proc print
        noobs
        data=sort_winner(obs=20);
run;
title;
footnote;

title1
'Research Question: Who are the top twenty win by runs with the highest number of home win?'
;

title2
'Rationale: A home win by runs is a good and respectable in cricket, there is a slightly higher chance of winning since the team has already has played a lot and has experience of the pitch, so more games at home increase the chance of winning the matches.'
;

footnote1
'The average win by runs for this dataset is 31.32071. While there are a couple outliers.The top twenty winners margin of win by runs numbers is definitely larger than any one. '
;

footnote2
'This shows that if a team can be skilled enough to win by large margin of runs, iy=t has a great chance of being next champions of cricket  .'
;

proc print 
        noobs 
        data = Matches_raw (obs=20);
    ;
    id 
        match_ID
    ;
    var 
        home win_by_runs
    ;
run;
title;
footnote;

title1
'Research Question: Who are the top 20 team with the highest score innings1_wickets average?'
;

title2
'Rationale: The average is generally considered the premier stat for hitters, so the batters with the highest averages should have highst innings1_wickets  .'
;

footnote1
' There is a good amount of teams with higest innings1_wickets under 1000 and highest innings1_wickets averages.'
;

footnote2
' On the other hand, I think that these are outliers and do not represent the winner since all but one of the teams shown with innings1_wickets above 1000 are significantly above 1000.'
;

footnote3
'I would say that the teams shown with low innings1_wickets did not get many winners.'
;

footnote4
'Overall, I think there is a correlation between innings1_wickets average and win_by_runs, but it is not as strong as the relationship with home wins'
;

proc print 
        noobs 
        data= Matches_raw (obs=20);
    ;
    id 
        match_ID
    ;
    var 
        innings1 win_by_runs
    ;
run;
title;
footnote;


title1
'Research Question: Who are the top 20 teams who win on away matches ?'
;

title2
'Rationale: We can see how the teams perform outside home.'
;

footnote1
'Sorting by this statistic determines the statistic between win and away and what are the chances of a team winning on an away match.'
;

footnote2
'Very few teams among the top 20 by win far away from home, this is a proven statistic since teams do not get to play a many number of matches on away grounds.'
;

proc print 
        noobs 
        data=  Matches_raw (obs=20)
    ;
    id 
        match_ID
    ;
    var 
        winner away
    ;
run;
title;
footnote;
