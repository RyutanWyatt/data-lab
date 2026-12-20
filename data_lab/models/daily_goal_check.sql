select
    date,
    steps,
    step_goal,
    steps >= step_goal as goal_met,
    weight_lbs,
    avg(steps) over (
        order by date
        rows between 6 preceding and current row
    ) as steps_7day_avg
from {{ ref('garmin_daily') }}