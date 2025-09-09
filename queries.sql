-- Finding out how his name is spelled
select rusher_player_name
from eagles;

-- Getting rushing records for Barkley in the regular season
select rusher_player_name
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG';


---------------------------------Wild Card---------------------------------

-- Yards
select sum(rushing_yards)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG';


-- Fumbles
select count(*)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and fumble = 1;

-- Fumbles Lost
select count(*)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and fumble_lost = 1;


------------------------------Divisional Round-------------------------------

-- Longest Rush
select max(rushing_yards)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG';


-- 20 or more yards
select count(rushing_yards)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and rushing_yards >= 20;


------------------------------Conference Championship-------------------------------

-- First Downs
select count(*)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and first_down_rush = 1;

-- Touchdowns
select count(*)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and rush_touchdown = 1;


------------------------------Super Bowl-------------------------------
select count(*)
from eagles
where rusher_player_name = 'S.Barkley' and season_type = 'REG' and two_point_attempt != 1;



/*  Helpful Column Categories

Rushing Plays
Kicking Plays
Fumbles and Turnovers
Player Information - Rushing

*/


select week, sum(yards_gained)
from eagles
group by week
order by sum(yards_gained) desc
