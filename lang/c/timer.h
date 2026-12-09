#ifndef _timer_h
#define _timer_h

#include <stdint.h>
#include <stdbool.h>
/* Clause INCLUDES */
#include "machine.h"

/* Clause IMPORTS */
#include "machine.h"
#define timer__board_passenger machine__board_passenger
#define timer__disembark_passenger machine__disembark_passenger
#define timer__insert_maintenance_key machine__insert_maintenance_key
#define timer__remove_key machine__remove_key
#define timer__open_door machine__open_door

#ifdef __cplusplus
extern "C" {
#endif /* __cplusplus */

/* Clause SETS */
typedef enum
{
    timer__UP,
    timer__DOWN
    
} timer__DIRECTIONS;
#define timer__DIRECTIONS__max 2
typedef enum
{
    timer__OPEN,
    timer__IDLE,
    timer__MOVING,
    timer__BROKEN,
    timer__MAINTENANCE
    
} timer__ELEVATOR_STATUS;
#define timer__ELEVATOR_STATUS__max 5
typedef enum
{
    timer__L0,
    timer__L1,
    timer__L2,
    timer__UP0,
    timer__UP1,
    timer__DOWN1,
    timer__DOWN2
    
} timer__BUTTONS;
#define timer__BUTTONS__max 7

/* Clause CONCRETE_CONSTANTS */
/* Basic constants */
/* Array and record constants */

/* Clause CONCRETE_VARIABLES */

extern void timer__INITIALISATION(void);

/* Clause OPERATIONS */

extern void timer__tick(void);
extern void timer__press_button(machine__BUTTONS button);
extern void timer__release_button(machine__BUTTONS button);
extern void timer__close_door(void);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif /* _timer_h */
