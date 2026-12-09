/* WARNING if type checker is not performed, translation could contain errors ! */

#include "timer.h"

/* Clause IMPORTS */
#include "machine.h"

/* Clause CONCRETE_CONSTANTS */
/* Basic constants */

/* Array and record constants */
/* Clause CONCRETE_VARIABLES */

static int32_t timer__global_time_value;
static int32_t timer__door_open_duration;
static int32_t timer__movement_duration;
/* Clause LOCAL_OPERATIONS */

static void timer__update_counters(void);
/* Clause INITIALISATION */
void timer__INITIALISATION(void)
{
    
    machine__INITIALISATION();
    timer__global_time_value = 0;
    timer__door_open_duration = 0;
    timer__movement_duration = 0;
}

/* Clause OPERATIONS */

void timer__tick(void)
{
    bool door_expired;
    bool movement_done;
    
    door_expired = (((timer__door_open_duration) >= (119)) ? true : false);
    movement_done = (((timer__movement_duration) >= (4)) ? true : false);
    timer__global_time_value = timer__global_time_value+1;
    timer__update_counters();
    machine__time_step(door_expired, movement_done);
}

void timer__press_button(machine__BUTTONS button)
{
    machine__press_button_at(button, timer__global_time_value);
}

void timer__release_button(machine__BUTTONS button)
{
    machine__release_button_at(button, timer__global_time_value);
}

void timer__close_door(void)
{
    machine__shut_door();
    timer__door_open_duration = 0;
}

void timer__update_counters(void)
{
    if((machine__elevator_state == machine__OPEN) &&
    ((timer__door_open_duration) < (119)))
    {
        timer__door_open_duration = timer__door_open_duration+1;
    }
    else if(((machine__elevator_state) != (machine__OPEN)) ||
    ((timer__door_open_duration) >= (119)))
    {
        timer__door_open_duration = 0;
    }
    if((machine__elevator_state == machine__MOVING) &&
    ((timer__movement_duration) < (4)))
    {
        timer__movement_duration = timer__movement_duration+1;
    }
    else if(((machine__elevator_state) != (machine__MOVING)) ||
    ((timer__movement_duration) >= (4)))
    {
        timer__movement_duration = 0;
    }
}
