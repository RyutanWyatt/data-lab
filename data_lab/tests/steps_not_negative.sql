select *
from {{ ref('daily_goal_check') }}
where steps < 0