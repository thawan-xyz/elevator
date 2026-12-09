#ifndef _machine_h
#define _machine_h

#include <stdint.h>
#include <stdbool.h>
#ifdef __cplusplus
extern "C" {
#endif /* __cplusplus */

/* Clause SETS */
typedef enum
{
    machine__UP,
    machine__DOWN
    
} machine__DIRECTIONS;
#define machine__DIRECTIONS__max 2
typedef enum
{
    machine__OPEN,
    machine__IDLE,
    machine__MOVING,
    machine__BROKEN,
    machine__MAINTENANCE
    
} machine__ELEVATOR_STATUS;
#define machine__ELEVATOR_STATUS__max 5
typedef enum
{
    machine__L0,
    machine__L1,
    machine__L2,
    machine__UP0,
    machine__UP1,
    machine__DOWN1,
    machine__DOWN2
    
} machine__BUTTONS;
#define machine__BUTTONS__max 7

/* Clause CONCRETE_CONSTANTS */
/* Basic constants */
typedef int machine__LEVELS;
#define machine__MAX_CAPACITY 450
/* Array and record constants */

/* Clause CONCRETE_VARIABLES */

extern machine__ELEVATOR_STATUS machine__elevator_state;
extern void machine__INITIALISATION(void);

/* Clause OPERATIONS */

extern void machine__time_step(bool door_expired, bool movement_done);
extern void machine__board_passenger(int32_t weight);
extern void machine__disembark_passenger(int32_t weight);
extern void machine__press_button_at(machine__BUTTONS button, int32_t now);
extern void machine__release_button_at(machine__BUTTONS button, int32_t now);
extern void machine__insert_maintenance_key(void);
extern void machine__remove_key(void);
extern void machine__open_door(void);
extern void machine__shut_door(void);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif /* _machine_h */
