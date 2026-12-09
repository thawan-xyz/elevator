/*
 * bridge.c - read-only getters for the generated elevator code.
 *
 * It includes the generated .c files directly, so it can read their
 * static variables. Because of that, compile ONLY bridge.c
 * (do not compile machine_i.c and timer_i.c separately):
 *
 *   gcc -c bridge.c
 *   g++ main.cpp bridge.o -o elevator
 */
#include "machine_i.c"
#include "timer_i.c"
#include "bridge.h"

/* ---------- machine_i ---------- */

int32_t bridge_get_floor(void)
{
    return machine__current_floor_value;
}

machine__DIRECTIONS bridge_get_direction(void)
{
    return machine__travel_direction;
}

machine__ELEVATOR_STATUS bridge_get_state(void)
{
    return machine__elevator_state;
}

int32_t bridge_get_total_weight(void)
{
    return machine__total_weight;
}

bool bridge_is_key_inserted(void)
{
    return machine__is_maintenance_key_inserted;
}

bool bridge_is_pending(machine__BUTTONS button)
{
    return machine__pending_requests_array[button];
}

bool bridge_is_pressed(machine__BUTTONS button)
{
    return machine__button_pressed_array[button];
}

bool bridge_is_tested(machine__BUTTONS button)
{
    return machine__tested_maintenance_buttons_array[button];
}

int32_t bridge_get_press_timestamp(machine__BUTTONS button)
{
    return machine__button_press_timestamps_array[button];
}

/* ---------- timer_i ---------- */

int32_t bridge_get_time(void)
{
    return timer__global_time_value;
}

int32_t bridge_get_door_open_duration(void)
{
    return timer__door_open_duration;
}

int32_t bridge_get_movement_duration(void)
{
    return timer__movement_duration;
}

/* ---------- names ---------- */

const char *bridge_state_name(machine__ELEVATOR_STATUS state)
{
    static const char *names[] = {"OPEN", "IDLE", "MOVING", "BROKEN", "MAINTENANCE"};
    return names[state];
}

const char *bridge_direction_name(machine__DIRECTIONS direction)
{
    static const char *names[] = {"UP", "DOWN"};
    return names[direction];
}

const char *bridge_button_name(machine__BUTTONS button)
{
    static const char *names[] = {"L0", "L1", "L2", "UP0", "UP1", "DOWN1", "DOWN2"};
    return names[button];
}
