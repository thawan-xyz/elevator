/* WARNING if type checker is not performed, translation could contain errors ! */

#include "machine.h"

/* Clause CONCRETE_CONSTANTS */
/* Basic constants */

#define machine__MAX_CAPACITY 450
/* Array and record constants */
/* Clause CONCRETE_VARIABLES */

static int32_t machine__current_floor_value;
static machine__DIRECTIONS machine__travel_direction;
static bool machine__is_maintenance_key_inserted;
static bool machine__pending_requests_array[7];
static bool machine__tested_maintenance_buttons_array[7];
static bool machine__button_pressed_array[7];
static int32_t machine__button_press_timestamps_array[7];
static int32_t machine__total_weight;
machine__ELEVATOR_STATUS machine__elevator_state;
/* Clause INITIALISATION */
void machine__INITIALISATION(void)
{
    unsigned int i = 0;
    machine__current_floor_value = 0;
    machine__travel_direction = machine__UP;
    machine__elevator_state = machine__OPEN;
    machine__is_maintenance_key_inserted = false;
    for(i = 0; i <= machine__BUTTONS__max-1;i++)
    {
        machine__pending_requests_array[i] = false;
    }
    for(i = 0; i <= machine__BUTTONS__max-1;i++)
    {
        machine__tested_maintenance_buttons_array[i] = false;
    }
    for(i = 0; i <= machine__BUTTONS__max-1;i++)
    {
        machine__button_pressed_array[i] = false;
    }
    for(i = 0; i <= machine__BUTTONS__max-1;i++)
    {
        machine__button_press_timestamps_array[i] = 0;
    }
    machine__total_weight = 0;
}

/* Clause OPERATIONS */

void machine__time_step(bool door_expired, bool movement_done)
{
    unsigned int i = 0;
    {
        for(i = 0; i <= machine__BUTTONS__max-1;i++)
        {
            machine__tested_maintenance_buttons_array[i] = false;
        }
        {
            machine__BUTTONS inner_button;
            machine__BUTTONS call_button;
            bool inner_pending;
            bool call_pending;
            bool pending_L0;
            bool pending_L1;
            bool pending_L2;
            bool pending_UP0;
            bool pending_UP1;
            bool pending_DOWN1;
            bool pending_DOWN2;
            
            pending_L0 = machine__pending_requests_array[machine__L0];
            pending_L1 = machine__pending_requests_array[machine__L1];
            pending_L2 = machine__pending_requests_array[machine__L2];
            pending_UP0 = machine__pending_requests_array[machine__UP0];
            pending_UP1 = machine__pending_requests_array[machine__UP1];
            pending_DOWN1 = machine__pending_requests_array[machine__DOWN1];
            pending_DOWN2 = machine__pending_requests_array[machine__DOWN2];
            if(machine__current_floor_value == 0)
            {
                inner_button = machine__L0;
                call_button = machine__UP0;
            }
            else if((machine__current_floor_value == 1) &&
            (machine__travel_direction == machine__UP))
            {
                inner_button = machine__L1;
                call_button = machine__UP1;
            }
            else if((machine__current_floor_value == 1) &&
            (machine__travel_direction == machine__DOWN))
            {
                inner_button = machine__L1;
                call_button = machine__DOWN1;
            }
            else if(machine__current_floor_value == 2)
            {
                inner_button = machine__L2;
                call_button = machine__DOWN2;
            }
            inner_pending = machine__pending_requests_array[inner_button];
            call_pending = machine__pending_requests_array[call_button];
            if((machine__elevator_state == machine__OPEN) &&
            (door_expired == true))
            {
                machine__elevator_state = machine__BROKEN;
            }
            else if((machine__elevator_state == machine__MOVING) &&
            (movement_done == true))
            {
                if((inner_pending == true) ||
                (call_pending == true))
                {
                    machine__elevator_state = machine__OPEN;
                    machine__pending_requests_array[inner_button] = false;
                    machine__pending_requests_array[call_button] = false;
                }
                else if((inner_pending == false) &&
                (call_pending == false))
                {
                    machine__elevator_state = machine__IDLE;
                }
            }
            else if((machine__elevator_state == machine__IDLE) &&
            (((inner_pending == true) ||
                    (call_pending == true))))
            {
                machine__elevator_state = machine__OPEN;
                machine__pending_requests_array[inner_button] = false;
                machine__pending_requests_array[call_button] = false;
            }
            else if((machine__elevator_state == machine__IDLE) &&
            ((machine__total_weight) <= (machine__MAX_CAPACITY)))
            {
                if((machine__current_floor_value == 0) &&
                ((((((pending_L1 == true) ||
                                    (pending_L2 == true)) ||
                                (pending_UP1 == true)) ||
                            (pending_DOWN1 == true)) ||
                        (pending_DOWN2 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 1;
                }
                else if((machine__current_floor_value == 2) &&
                ((((((pending_L0 == true) ||
                                    (pending_L1 == true)) ||
                                (pending_UP0 == true)) ||
                            (pending_UP1 == true)) ||
                        (pending_DOWN1 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 1;
                }
                else if(((machine__current_floor_value == 1) &&
                    (machine__travel_direction == machine__UP)) &&
                (((pending_L2 == true) ||
                        (pending_DOWN2 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 2;
                    machine__travel_direction = machine__DOWN;
                }
                else if(((machine__current_floor_value == 1) &&
                    (machine__travel_direction == machine__DOWN)) &&
                (((pending_L0 == true) ||
                        (pending_UP0 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 0;
                    machine__travel_direction = machine__UP;
                }
                else if(((machine__current_floor_value == 1) &&
                    (machine__travel_direction == machine__UP)) &&
                (pending_DOWN1 == true))
                {
                    machine__travel_direction = machine__DOWN;
                }
                else if(((machine__current_floor_value == 1) &&
                    (machine__travel_direction == machine__DOWN)) &&
                (pending_UP1 == true))
                {
                    machine__travel_direction = machine__UP;
                }
                else if((machine__current_floor_value == 1) &&
                (((pending_L0 == true) ||
                        (pending_UP0 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 0;
                    machine__travel_direction = machine__UP;
                }
                else if((machine__current_floor_value == 1) &&
                (((pending_L2 == true) ||
                        (pending_DOWN2 == true))))
                {
                    machine__elevator_state = machine__MOVING;
                    machine__current_floor_value = 2;
                    machine__travel_direction = machine__DOWN;
                }
            }
        }
    }
}

void machine__board_passenger(int32_t weight)
{
    machine__total_weight = machine__total_weight+weight;
}

void machine__disembark_passenger(int32_t weight)
{
    machine__total_weight = machine__total_weight-weight;
}

void machine__press_button_at(machine__BUTTONS button, int32_t now)
{
    machine__button_pressed_array[button] = true;
    machine__button_press_timestamps_array[button] = now;
}

void machine__release_button_at(machine__BUTTONS button, int32_t now)
{
    int32_t held_time;
    
    held_time = now-machine__button_press_timestamps_array[button];
    if(machine__elevator_state == machine__MAINTENANCE)
    {
        machine__tested_maintenance_buttons_array[button] = true;
    }
    else if((held_time) >= (3))
    {
        machine__pending_requests_array[button] = false;
    }
    else if((held_time) < (3))
    {
        machine__pending_requests_array[button] = true;
    }
    machine__button_pressed_array[button] = false;
}

void machine__insert_maintenance_key(void)
{
    unsigned int i = 0;
    {
        machine__is_maintenance_key_inserted = true;
        machine__elevator_state = machine__MAINTENANCE;
        for(i = 0; i <= machine__BUTTONS__max-1;i++)
        {
            machine__pending_requests_array[i] = false;
        }
        for(i = 0; i <= machine__BUTTONS__max-1;i++)
        {
            machine__button_pressed_array[i] = false;
        }
    }
}

void machine__remove_key(void)
{
    machine__is_maintenance_key_inserted = false;
    machine__elevator_state = machine__OPEN;
}

void machine__open_door(void)
{
    machine__elevator_state = machine__OPEN;
    if(machine__current_floor_value == 0)
    {
        machine__pending_requests_array[machine__L0] = false;
        machine__pending_requests_array[machine__UP0] = false;
    }
    else if(machine__current_floor_value == 1)
    {
        machine__pending_requests_array[machine__L1] = false;
        if(machine__travel_direction == machine__UP)
        {
            machine__pending_requests_array[machine__UP1] = false;
        }
        else if(machine__travel_direction == machine__DOWN)
        {
            machine__pending_requests_array[machine__DOWN1] = false;
        }
    }
    else if(machine__current_floor_value == 2)
    {
        machine__pending_requests_array[machine__L2] = false;
        machine__pending_requests_array[machine__DOWN2] = false;
    }
}

void machine__shut_door(void)
{
    machine__elevator_state = machine__IDLE;
}
