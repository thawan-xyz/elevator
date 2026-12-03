Normalised(
THEORY MagicNumberX IS
  MagicNumber(Implementation(machine_i))==(3.5)
END
&
THEORY UpperLevelX IS
  First_Level(Implementation(machine_i))==(Machine(machine));
  Level(Implementation(machine_i))==(1);
  Upper_Level(Implementation(machine_i))==(Machine(machine))
END
&
THEORY LoadedStructureX IS
  Implementation(machine_i)
END
&
THEORY ListSeesX IS
  List_Sees(Implementation(machine_i))==(?)
END
&
THEORY ListIncludesX IS
  List_Includes(Implementation(machine_i))==(?);
  Inherited_List_Includes(Implementation(machine_i))==(?)
END
&
THEORY ListPromotesX IS
  List_Promotes(Implementation(machine_i))==(?)
END
&
THEORY ListExtendsX IS
  List_Extends(Implementation(machine_i))==(?)
END
&
THEORY ListVariablesX IS
  External_Context_List_Variables(Implementation(machine_i))==(?);
  Context_List_Variables(Implementation(machine_i))==(?);
  Abstract_List_Variables(Implementation(machine_i))==(is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights);
  Local_List_Variables(Implementation(machine_i))==(?);
  List_Variables(Implementation(machine_i))==(?);
  External_List_Variables(Implementation(machine_i))==(?)
END
&
THEORY ListVisibleVariablesX IS
  Inherited_List_VisibleVariables(Implementation(machine_i))==(elevator_state);
  Abstract_List_VisibleVariables(Implementation(machine_i))==(elevator_state);
  External_List_VisibleVariables(Implementation(machine_i))==(?);
  Expanded_List_VisibleVariables(Implementation(machine_i))==(?);
  List_VisibleVariables(Implementation(machine_i))==(total_weight,button_press_timestamps_array,button_pressed_array,tested_maintenance_buttons_array,pending_requests_array,is_maintenance_key_inserted,travel_direction,current_floor_value);
  Internal_List_VisibleVariables(Implementation(machine_i))==(total_weight,button_press_timestamps_array,button_pressed_array,tested_maintenance_buttons_array,pending_requests_array,is_maintenance_key_inserted,travel_direction,current_floor_value)
END
&
THEORY ListInvariantX IS
  Gluing_Seen_List_Invariant(Implementation(machine_i))==(btrue);
  Expanded_List_Invariant(Implementation(machine_i))==(btrue);
  Abstract_List_Invariant(Implementation(machine_i))==(passenger_weights: seq(NATURAL) & current_floor: NATURAL & current_floor: LEVELS & travel_direction: DIRECTIONS & elevator_state: ELEVATOR_STATUS & pending_requests <: BUTTONS & pending_requests: FIN(BUTTONS) & tested_maintenance_buttons <: BUTTONS & button_press_timestamps: BUTTONS +-> NATURAL & (current_floor = 0 => travel_direction = UP) & (current_floor = 2 => travel_direction = DOWN) & is_maintenance_key_inserted: BOOL);
  Context_List_Invariant(Implementation(machine_i))==(btrue);
  List_Invariant(Implementation(machine_i))==(current_floor_value: LEVELS & current_floor_value = current_floor & travel_direction: DIRECTIONS & is_maintenance_key_inserted: BOOL & pending_requests_array: BUTTONS --> BOOL & pending_requests = pending_requests_array~[{TRUE}] & tested_maintenance_buttons_array: BUTTONS --> BOOL & tested_maintenance_buttons = tested_maintenance_buttons_array~[{TRUE}] & button_pressed_array: BUTTONS --> BOOL & button_press_timestamps_array: BUTTONS --> NAT & button_press_timestamps = button_pressed_array~[{TRUE}]<|button_press_timestamps_array & total_weight: NAT & total_weight = SIGMA(idx).(idx: dom(passenger_weights) | passenger_weights(idx)))
END
&
THEORY ListAssertionsX IS
  Expanded_List_Assertions(Implementation(machine_i))==(btrue);
  Abstract_List_Assertions(Implementation(machine_i))==(btrue);
  Context_List_Assertions(Implementation(machine_i))==(btrue);
  List_Assertions(Implementation(machine_i))==(btrue)
END
&
THEORY ListCoverageX IS
  List_Coverage(Implementation(machine_i))==(btrue)
END
&
THEORY ListExclusivityX IS
  List_Exclusivity(Implementation(machine_i))==(btrue)
END
&
THEORY ListInitialisationX IS
  Expanded_List_Initialisation(Implementation(machine_i))==((0: INT | current_floor_value:=0);travel_direction:=UP;elevator_state:=OPEN;is_maintenance_key_inserted:=FALSE;pending_requests_array:=BUTTONS*{FALSE};tested_maintenance_buttons_array:=BUTTONS*{FALSE};button_pressed_array:=BUTTONS*{FALSE};button_press_timestamps_array:=BUTTONS*{0};(0: INT | total_weight:=0));
  Context_List_Initialisation(Implementation(machine_i))==(skip);
  List_Initialisation(Implementation(machine_i))==(current_floor_value:=0;travel_direction:=UP;elevator_state:=OPEN;is_maintenance_key_inserted:=FALSE;pending_requests_array:=BUTTONS*{FALSE};tested_maintenance_buttons_array:=BUTTONS*{FALSE};button_pressed_array:=BUTTONS*{FALSE};button_press_timestamps_array:=BUTTONS*{0};total_weight:=0)
END
&
THEORY ListParametersX IS
  List_Parameters(Implementation(machine_i))==(?)
END
&
THEORY ListInstanciatedParametersX END
&
THEORY ListConstraintsX IS
  List_Constraints(Implementation(machine_i))==(btrue);
  List_Context_Constraints(Implementation(machine_i))==(btrue)
END
&
THEORY ListOperationsX IS
  Internal_List_Operations(Implementation(machine_i))==(time_step,board_passenger,disembark_passenger,press_button_at,release_button_at,insert_maintenance_key,remove_key,open_door,shut_door);
  List_Operations(Implementation(machine_i))==(time_step,board_passenger,disembark_passenger,press_button_at,release_button_at,insert_maintenance_key,remove_key,open_door,shut_door)
END
&
THEORY ListInputX IS
  List_Input(Implementation(machine_i),time_step)==(door_expired,movement_done);
  List_Input(Implementation(machine_i),board_passenger)==(weight);
  List_Input(Implementation(machine_i),disembark_passenger)==(weight);
  List_Input(Implementation(machine_i),press_button_at)==(button,now);
  List_Input(Implementation(machine_i),release_button_at)==(button,now);
  List_Input(Implementation(machine_i),insert_maintenance_key)==(?);
  List_Input(Implementation(machine_i),remove_key)==(?);
  List_Input(Implementation(machine_i),open_door)==(?);
  List_Input(Implementation(machine_i),shut_door)==(?)
END
&
THEORY ListOutputX IS
  List_Output(Implementation(machine_i),time_step)==(?);
  List_Output(Implementation(machine_i),board_passenger)==(?);
  List_Output(Implementation(machine_i),disembark_passenger)==(?);
  List_Output(Implementation(machine_i),press_button_at)==(?);
  List_Output(Implementation(machine_i),release_button_at)==(?);
  List_Output(Implementation(machine_i),insert_maintenance_key)==(?);
  List_Output(Implementation(machine_i),remove_key)==(?);
  List_Output(Implementation(machine_i),open_door)==(?);
  List_Output(Implementation(machine_i),shut_door)==(?)
END
&
THEORY ListHeaderX IS
  List_Header(Implementation(machine_i),time_step)==(time_step(door_expired,movement_done));
  List_Header(Implementation(machine_i),board_passenger)==(board_passenger(weight));
  List_Header(Implementation(machine_i),disembark_passenger)==(disembark_passenger(weight));
  List_Header(Implementation(machine_i),press_button_at)==(press_button_at(button,now));
  List_Header(Implementation(machine_i),release_button_at)==(release_button_at(button,now));
  List_Header(Implementation(machine_i),insert_maintenance_key)==(insert_maintenance_key);
  List_Header(Implementation(machine_i),remove_key)==(remove_key);
  List_Header(Implementation(machine_i),open_door)==(open_door);
  List_Header(Implementation(machine_i),shut_door)==(shut_door)
END
&
THEORY ListPreconditionX IS
  Own_Precondition(Implementation(machine_i),time_step)==(btrue);
  List_Precondition(Implementation(machine_i),time_step)==(door_expired: BOOL & movement_done: BOOL);
  Own_Precondition(Implementation(machine_i),board_passenger)==(btrue);
  List_Precondition(Implementation(machine_i),board_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT);
  Own_Precondition(Implementation(machine_i),disembark_passenger)==(btrue);
  List_Precondition(Implementation(machine_i),disembark_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & weight: ran(passenger_weights));
  Own_Precondition(Implementation(machine_i),press_button_at)==(btrue);
  List_Precondition(Implementation(machine_i),press_button_at)==(button: BUTTONS & button/:dom(button_press_timestamps) & now: NAT);
  Own_Precondition(Implementation(machine_i),release_button_at)==(btrue);
  List_Precondition(Implementation(machine_i),release_button_at)==(button: BUTTONS & button: dom(button_press_timestamps) & now: NAT);
  Own_Precondition(Implementation(machine_i),insert_maintenance_key)==(btrue);
  List_Precondition(Implementation(machine_i),insert_maintenance_key)==(is_maintenance_key_inserted = FALSE & elevator_state = BROKEN);
  Own_Precondition(Implementation(machine_i),remove_key)==(btrue);
  List_Precondition(Implementation(machine_i),remove_key)==(is_maintenance_key_inserted = TRUE);
  Own_Precondition(Implementation(machine_i),open_door)==(btrue);
  List_Precondition(Implementation(machine_i),open_door)==(elevator_state = IDLE);
  Own_Precondition(Implementation(machine_i),shut_door)==(btrue);
  List_Precondition(Implementation(machine_i),shut_door)==(elevator_state = OPEN)
END
&
THEORY ListSubstitutionX IS
  Expanded_List_Substitution(Implementation(machine_i),shut_door)==(elevator_state = OPEN | elevator_state:=IDLE);
  Expanded_List_Substitution(Implementation(machine_i),open_door)==(elevator_state = IDLE | elevator_state:=OPEN;(current_floor_value = 0 ==> ((L0: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{L0|->FALSE});(UP0: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{UP0|->FALSE})) [] not(current_floor_value = 0) ==> (current_floor_value = 1 ==> ((L1: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{L1|->FALSE});(travel_direction = UP ==> (UP1: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{UP1|->FALSE}) [] not(travel_direction = UP) ==> (travel_direction = DOWN ==> (DOWN1: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{DOWN1|->FALSE}) [] not(travel_direction = DOWN) ==> skip))) [] not(current_floor_value = 1) ==> (current_floor_value = 2 ==> ((L2: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{L2|->FALSE});(DOWN2: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{DOWN2|->FALSE})) [] not(current_floor_value = 2) ==> skip))));
  Expanded_List_Substitution(Implementation(machine_i),remove_key)==(is_maintenance_key_inserted = TRUE | is_maintenance_key_inserted:=FALSE;elevator_state:=OPEN);
  Expanded_List_Substitution(Implementation(machine_i),insert_maintenance_key)==(is_maintenance_key_inserted = FALSE & elevator_state = BROKEN | is_maintenance_key_inserted:=TRUE;elevator_state:=MAINTENANCE;pending_requests_array:=BUTTONS*{FALSE};button_pressed_array:=BUTTONS*{FALSE});
  Expanded_List_Substitution(Implementation(machine_i),release_button_at)==(button: BUTTONS & button: dom(button_press_timestamps) & now: NAT | @held_time.((button: dom(button_press_timestamps_array) & now-button_press_timestamps_array(button): INT & now: INT & button_press_timestamps_array(button): INT | held_time:=now-button_press_timestamps_array(button));(elevator_state = MAINTENANCE ==> (button: dom(tested_maintenance_buttons_array) | tested_maintenance_buttons_array:=tested_maintenance_buttons_array<+{button|->TRUE}) [] not(elevator_state = MAINTENANCE) ==> (held_time>=3 ==> (button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{button|->FALSE}) [] not(held_time>=3) ==> (held_time<3 ==> (button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{button|->TRUE}) [] not(held_time<3) ==> skip)));(button: dom(button_pressed_array) | button_pressed_array:=button_pressed_array<+{button|->FALSE})));
  Expanded_List_Substitution(Implementation(machine_i),press_button_at)==(button: BUTTONS & button/:dom(button_press_timestamps) & now: NAT | (button: dom(button_pressed_array) | button_pressed_array:=button_pressed_array<+{button|->TRUE});(button: dom(button_press_timestamps_array) & now: INT | button_press_timestamps_array:=button_press_timestamps_array<+{button|->now}));
  Expanded_List_Substitution(Implementation(machine_i),disembark_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & weight: ran(passenger_weights) & total_weight-weight: INT & total_weight: INT & weight: INT | total_weight:=total_weight-weight);
  Expanded_List_Substitution(Implementation(machine_i),board_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & total_weight+weight: INT & total_weight: INT & weight: INT | total_weight:=total_weight+weight);
  Expanded_List_Substitution(Implementation(machine_i),time_step)==(door_expired: BOOL & movement_done: BOOL | tested_maintenance_buttons_array:=BUTTONS*{FALSE};@(inner_button,call_button,inner_pending,call_pending,pending_L0,pending_L1,pending_L2,pending_UP0,pending_UP1,pending_DOWN1,pending_DOWN2).((L0: dom(pending_requests_array) | pending_L0:=pending_requests_array(L0));(L1: dom(pending_requests_array) | pending_L1:=pending_requests_array(L1));(L2: dom(pending_requests_array) | pending_L2:=pending_requests_array(L2));(UP0: dom(pending_requests_array) | pending_UP0:=pending_requests_array(UP0));(UP1: dom(pending_requests_array) | pending_UP1:=pending_requests_array(UP1));(DOWN1: dom(pending_requests_array) | pending_DOWN1:=pending_requests_array(DOWN1));(DOWN2: dom(pending_requests_array) | pending_DOWN2:=pending_requests_array(DOWN2));(current_floor_value = 0 ==> (inner_button:=L0;call_button:=UP0) [] not(current_floor_value = 0) ==> (current_floor_value = 1 & travel_direction = UP ==> (inner_button:=L1;call_button:=UP1) [] not(current_floor_value = 1 & travel_direction = UP) ==> (current_floor_value = 1 & travel_direction = DOWN ==> (inner_button:=L1;call_button:=DOWN1) [] not(current_floor_value = 1 & travel_direction = DOWN) ==> (current_floor_value = 2 ==> (inner_button:=L2;call_button:=DOWN2) [] not(current_floor_value = 2) ==> skip))));(inner_button: dom(pending_requests_array) | inner_pending:=pending_requests_array(inner_button));(call_button: dom(pending_requests_array) | call_pending:=pending_requests_array(call_button));(elevator_state = OPEN & door_expired = TRUE ==> elevator_state:=BROKEN [] not(elevator_state = OPEN & door_expired = TRUE) ==> (elevator_state = MOVING & movement_done = TRUE ==> (inner_pending = TRUE or call_pending = TRUE ==> (elevator_state:=OPEN;(inner_button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{inner_button|->FALSE});(call_button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{call_button|->FALSE})) [] not(inner_pending = TRUE or call_pending = TRUE) ==> (inner_pending = FALSE & call_pending = FALSE ==> elevator_state:=IDLE [] not(inner_pending = FALSE & call_pending = FALSE) ==> skip)) [] not(elevator_state = MOVING & movement_done = TRUE) ==> (elevator_state = IDLE & (inner_pending = TRUE or call_pending = TRUE) ==> (elevator_state:=OPEN;(inner_button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{inner_button|->FALSE});(call_button: dom(pending_requests_array) | pending_requests_array:=pending_requests_array<+{call_button|->FALSE})) [] not(elevator_state = IDLE & (inner_pending = TRUE or call_pending = TRUE)) ==> (elevator_state = IDLE & total_weight<=MAX_CAPACITY ==> (current_floor_value = 0 & (pending_L1 = TRUE or pending_L2 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE or pending_DOWN2 = TRUE) ==> (elevator_state:=MOVING;(1: INT | current_floor_value:=1)) [] not(current_floor_value = 0 & (pending_L1 = TRUE or pending_L2 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE or pending_DOWN2 = TRUE)) ==> (current_floor_value = 2 & (pending_L0 = TRUE or pending_L1 = TRUE or pending_UP0 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE) ==> (elevator_state:=MOVING;(1: INT | current_floor_value:=1)) [] not(current_floor_value = 2 & (pending_L0 = TRUE or pending_L1 = TRUE or pending_UP0 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE)) ==> (current_floor_value = 1 & travel_direction = UP & (pending_L2 = TRUE or pending_DOWN2 = TRUE) ==> (elevator_state:=MOVING;(2: INT | current_floor_value:=2);travel_direction:=DOWN) [] not(current_floor_value = 1 & travel_direction = UP & (pending_L2 = TRUE or pending_DOWN2 = TRUE)) ==> (current_floor_value = 1 & travel_direction = DOWN & (pending_L0 = TRUE or pending_UP0 = TRUE) ==> (elevator_state:=MOVING;(0: INT | current_floor_value:=0);travel_direction:=UP) [] not(current_floor_value = 1 & travel_direction = DOWN & (pending_L0 = TRUE or pending_UP0 = TRUE)) ==> (current_floor_value = 1 & travel_direction = UP & pending_DOWN1 = TRUE ==> travel_direction:=DOWN [] not(current_floor_value = 1 & travel_direction = UP & pending_DOWN1 = TRUE) ==> (current_floor_value = 1 & travel_direction = DOWN & pending_UP1 = TRUE ==> travel_direction:=UP [] not(current_floor_value = 1 & travel_direction = DOWN & pending_UP1 = TRUE) ==> (current_floor_value = 1 & (pending_L0 = TRUE or pending_UP0 = TRUE) ==> (elevator_state:=MOVING;(0: INT | current_floor_value:=0);travel_direction:=UP) [] not(current_floor_value = 1 & (pending_L0 = TRUE or pending_UP0 = TRUE)) ==> (current_floor_value = 1 & (pending_L2 = TRUE or pending_DOWN2 = TRUE) ==> (elevator_state:=MOVING;(2: INT | current_floor_value:=2);travel_direction:=DOWN) [] not(current_floor_value = 1 & (pending_L2 = TRUE or pending_DOWN2 = TRUE)) ==> skip)))))))) [] not(elevator_state = IDLE & total_weight<=MAX_CAPACITY) ==> skip))))));
  List_Substitution(Implementation(machine_i),time_step)==(tested_maintenance_buttons_array:=BUTTONS*{FALSE};VAR inner_button,call_button,inner_pending,call_pending,pending_L0,pending_L1,pending_L2,pending_UP0,pending_UP1,pending_DOWN1,pending_DOWN2 IN pending_L0:=pending_requests_array(L0);pending_L1:=pending_requests_array(L1);pending_L2:=pending_requests_array(L2);pending_UP0:=pending_requests_array(UP0);pending_UP1:=pending_requests_array(UP1);pending_DOWN1:=pending_requests_array(DOWN1);pending_DOWN2:=pending_requests_array(DOWN2);IF current_floor_value = 0 THEN inner_button:=L0;call_button:=UP0 ELSIF current_floor_value = 1 & travel_direction = UP THEN inner_button:=L1;call_button:=UP1 ELSIF current_floor_value = 1 & travel_direction = DOWN THEN inner_button:=L1;call_button:=DOWN1 ELSIF current_floor_value = 2 THEN inner_button:=L2;call_button:=DOWN2 END;inner_pending:=pending_requests_array(inner_button);call_pending:=pending_requests_array(call_button);IF elevator_state = OPEN & door_expired = TRUE THEN elevator_state:=BROKEN ELSIF elevator_state = MOVING & movement_done = TRUE THEN IF inner_pending = TRUE or call_pending = TRUE THEN elevator_state:=OPEN;pending_requests_array(inner_button):=FALSE;pending_requests_array(call_button):=FALSE ELSIF inner_pending = FALSE & call_pending = FALSE THEN elevator_state:=IDLE END ELSIF elevator_state = IDLE & (inner_pending = TRUE or call_pending = TRUE) THEN elevator_state:=OPEN;pending_requests_array(inner_button):=FALSE;pending_requests_array(call_button):=FALSE ELSIF elevator_state = IDLE & total_weight<=MAX_CAPACITY THEN IF current_floor_value = 0 & (pending_L1 = TRUE or pending_L2 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE or pending_DOWN2 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=1 ELSIF current_floor_value = 2 & (pending_L0 = TRUE or pending_L1 = TRUE or pending_UP0 = TRUE or pending_UP1 = TRUE or pending_DOWN1 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=1 ELSIF current_floor_value = 1 & travel_direction = UP & (pending_L2 = TRUE or pending_DOWN2 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=2;travel_direction:=DOWN ELSIF current_floor_value = 1 & travel_direction = DOWN & (pending_L0 = TRUE or pending_UP0 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=0;travel_direction:=UP ELSIF current_floor_value = 1 & travel_direction = UP & pending_DOWN1 = TRUE THEN travel_direction:=DOWN ELSIF current_floor_value = 1 & travel_direction = DOWN & pending_UP1 = TRUE THEN travel_direction:=UP ELSIF current_floor_value = 1 & (pending_L0 = TRUE or pending_UP0 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=0;travel_direction:=UP ELSIF current_floor_value = 1 & (pending_L2 = TRUE or pending_DOWN2 = TRUE) THEN elevator_state:=MOVING;current_floor_value:=2;travel_direction:=DOWN END END END);
  List_Substitution(Implementation(machine_i),board_passenger)==(total_weight:=total_weight+weight);
  List_Substitution(Implementation(machine_i),disembark_passenger)==(total_weight:=total_weight-weight);
  List_Substitution(Implementation(machine_i),press_button_at)==(button_pressed_array(button):=TRUE;button_press_timestamps_array(button):=now);
  List_Substitution(Implementation(machine_i),release_button_at)==(VAR held_time IN held_time:=now-button_press_timestamps_array(button);IF elevator_state = MAINTENANCE THEN tested_maintenance_buttons_array(button):=TRUE ELSIF held_time>=3 THEN pending_requests_array(button):=FALSE ELSIF held_time<3 THEN pending_requests_array(button):=TRUE END;button_pressed_array(button):=FALSE END);
  List_Substitution(Implementation(machine_i),insert_maintenance_key)==(is_maintenance_key_inserted:=TRUE;elevator_state:=MAINTENANCE;pending_requests_array:=BUTTONS*{FALSE};button_pressed_array:=BUTTONS*{FALSE});
  List_Substitution(Implementation(machine_i),remove_key)==(is_maintenance_key_inserted:=FALSE;elevator_state:=OPEN);
  List_Substitution(Implementation(machine_i),open_door)==(elevator_state:=OPEN;IF current_floor_value = 0 THEN pending_requests_array(L0):=FALSE;pending_requests_array(UP0):=FALSE ELSIF current_floor_value = 1 THEN pending_requests_array(L1):=FALSE;IF travel_direction = UP THEN pending_requests_array(UP1):=FALSE ELSIF travel_direction = DOWN THEN pending_requests_array(DOWN1):=FALSE END ELSIF current_floor_value = 2 THEN pending_requests_array(L2):=FALSE;pending_requests_array(DOWN2):=FALSE END);
  List_Substitution(Implementation(machine_i),shut_door)==(elevator_state:=IDLE)
END
&
THEORY ListConstantsX IS
  List_Valuable_Constants(Implementation(machine_i))==(LEVELS,MAX_CAPACITY);
  Inherited_List_Constants(Implementation(machine_i))==(LEVELS,MAX_CAPACITY);
  List_Constants(Implementation(machine_i))==(?)
END
&
THEORY ListSetsX IS
  Set_Definition(Implementation(machine_i),BUTTONS)==({L0,L1,L2,UP0,UP1,DOWN1,DOWN2});
  Context_List_Enumerated(Implementation(machine_i))==(?);
  Context_List_Defered(Implementation(machine_i))==(?);
  Context_List_Sets(Implementation(machine_i))==(?);
  List_Own_Enumerated(Implementation(machine_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  List_Valuable_Sets(Implementation(machine_i))==(?);
  Inherited_List_Enumerated(Implementation(machine_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  Inherited_List_Defered(Implementation(machine_i))==(?);
  Inherited_List_Sets(Implementation(machine_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  List_Enumerated(Implementation(machine_i))==(?);
  List_Defered(Implementation(machine_i))==(?);
  List_Sets(Implementation(machine_i))==(?);
  Set_Definition(Implementation(machine_i),ELEVATOR_STATUS)==({OPEN,IDLE,MOVING,BROKEN,MAINTENANCE});
  Set_Definition(Implementation(machine_i),DIRECTIONS)==({UP,DOWN})
END
&
THEORY ListHiddenConstantsX IS
  Abstract_List_HiddenConstants(Implementation(machine_i))==(SERVED);
  Expanded_List_HiddenConstants(Implementation(machine_i))==(?);
  List_HiddenConstants(Implementation(machine_i))==(?);
  External_List_HiddenConstants(Implementation(machine_i))==(?)
END
&
THEORY ListPropertiesX IS
  Abstract_List_Properties(Implementation(machine_i))==(LEVELS = 0..2 & MAX_CAPACITY = 450 & SERVED: LEVELS*DIRECTIONS <-> BUTTONS & SERVED = {0|->UP|->L0,0|->UP|->UP0,0|->DOWN|->L0,0|->DOWN|->UP0,1|->UP|->L1,1|->UP|->UP1,1|->DOWN|->L1,1|->DOWN|->DOWN1,2|->UP|->L2,2|->UP|->DOWN2,2|->DOWN|->L2,2|->DOWN|->DOWN2} & DIRECTIONS: FIN(INTEGER) & not(DIRECTIONS = {}) & ELEVATOR_STATUS: FIN(INTEGER) & not(ELEVATOR_STATUS = {}) & BUTTONS: FIN(INTEGER) & not(BUTTONS = {}));
  Context_List_Properties(Implementation(machine_i))==(btrue);
  Inherited_List_Properties(Implementation(machine_i))==(btrue);
  List_Properties(Implementation(machine_i))==(btrue)
END
&
THEORY ListValuesX IS
  Precond_Valued_Objects(Implementation(machine_i))==(btrue);
  Values_Subs(Implementation(machine_i))==(LEVELS,MAX_CAPACITY: 0..2,450);
  List_Values(Implementation(machine_i))==(LEVELS = 0..2;MAX_CAPACITY = 450)
END
&
THEORY ListSeenInfoX END
&
THEORY ListIncludedOperationsX END
&
THEORY InheritedEnvX IS
  Operations(Implementation(machine_i))==(Type(shut_door) == Cst(No_type,No_type);Type(open_door) == Cst(No_type,No_type);Type(remove_key) == Cst(No_type,No_type);Type(insert_maintenance_key) == Cst(No_type,No_type);Type(release_button_at) == Cst(No_type,etype(BUTTONS,?,?)*btype(INTEGER,?,?));Type(press_button_at) == Cst(No_type,etype(BUTTONS,?,?)*btype(INTEGER,?,?));Type(disembark_passenger) == Cst(No_type,btype(INTEGER,?,?));Type(board_passenger) == Cst(No_type,btype(INTEGER,?,?));Type(time_step) == Cst(No_type,btype(BOOL,?,?)*btype(BOOL,?,?)));
  VisibleVariables(Implementation(machine_i))==(Type(elevator_state) == Mvv(etype(ELEVATOR_STATUS,?,?));Type(current_floor_value) == Mvv(btype(INTEGER,?,?));Type(travel_direction) == Mvv(etype(DIRECTIONS,?,?));Type(is_maintenance_key_inserted) == Mvv(btype(BOOL,?,?));Type(pending_requests_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(tested_maintenance_buttons_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(button_pressed_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(button_press_timestamps_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(INTEGER,0,MAXINT)));Type(total_weight) == Mvv(btype(INTEGER,?,?)));
  Constants(Implementation(machine_i))==(Type(UP) == Cst(etype(DIRECTIONS,0,1));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(L0) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?)))
END
&
THEORY ListVisibleStaticX END
&
THEORY ListOfIdsX IS
  List_Of_Ids(Implementation(machine_i)) == (? | ? | ? | ? | time_step,board_passenger,disembark_passenger,press_button_at,release_button_at,insert_maintenance_key,remove_key,open_door,shut_door | ? | ? | ? | machine_i);
  List_Of_HiddenCst_Ids(Implementation(machine_i)) == (? | ?);
  List_Of_VisibleCst_Ids(Implementation(machine_i)) == (?);
  List_Of_VisibleVar_Ids(Implementation(machine_i)) == (total_weight,button_press_timestamps_array,button_pressed_array,tested_maintenance_buttons_array,pending_requests_array,is_maintenance_key_inserted,travel_direction,current_floor_value | ?);
  List_Of_Ids_SeenBNU(Implementation(machine_i)) == (?: ?)
END
&
THEORY SetsEnvX IS
  Sets(Implementation(machine_i)) == (Type(BUTTONS) == Cst(SetOf(etype(BUTTONS,0,6)));Type(ELEVATOR_STATUS) == Cst(SetOf(etype(ELEVATOR_STATUS,0,4)));Type(DIRECTIONS) == Cst(SetOf(etype(DIRECTIONS,0,1))))
END
&
THEORY ConstantsEnvX IS
  Constants(Implementation(machine_i)) == (Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L0) == Cst(etype(BUTTONS,0,6));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(UP) == Cst(etype(DIRECTIONS,0,1)))
END
&
THEORY VisibleVariablesEnvX IS
  VisibleVariables(Implementation(machine_i)) == (Type(total_weight) == Mvv(btype(INTEGER,?,?));Type(button_press_timestamps_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(INTEGER,0,MAXINT)));Type(button_pressed_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(tested_maintenance_buttons_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(pending_requests_array) == Mvv(SetOf(etype(BUTTONS,0,6)*btype(BOOL,0,1)));Type(is_maintenance_key_inserted) == Mvv(btype(BOOL,?,?));Type(travel_direction) == Mvv(etype(DIRECTIONS,?,?));Type(current_floor_value) == Mvv(btype(INTEGER,?,?));Type(elevator_state) == Mvv(etype(ELEVATOR_STATUS,?,?)))
END
&
THEORY VariablesLocEnvX IS
  Variables_Loc(Implementation(machine_i),time_step, 1) == (Type(inner_button) == Lvl(etype(BUTTONS,?,?));Type(call_button) == Lvl(etype(BUTTONS,?,?));Type(inner_pending) == Lvl(btype(BOOL,?,?));Type(call_pending) == Lvl(btype(BOOL,?,?));Type(pending_L0) == Lvl(btype(BOOL,?,?));Type(pending_L1) == Lvl(btype(BOOL,?,?));Type(pending_L2) == Lvl(btype(BOOL,?,?));Type(pending_UP0) == Lvl(btype(BOOL,?,?));Type(pending_UP1) == Lvl(btype(BOOL,?,?));Type(pending_DOWN1) == Lvl(btype(BOOL,?,?));Type(pending_DOWN2) == Lvl(btype(BOOL,?,?)));
  Variables_Loc(Implementation(machine_i),release_button_at, 1) == (Type(held_time) == Lvl(btype(INTEGER,?,?)))
END
&
THEORY TCIntRdX IS
  predB0 == OK;
  extended_sees == KO;
  B0check_tab == KO;
  local_op == OK;
  abstract_constants_visible_in_values == KO;
  project_type == SOFTWARE_TYPE;
  event_b_deadlockfreeness == KO;
  variant_clause_mandatory == KO;
  event_b_coverage == KO;
  event_b_exclusivity == KO;
  genFeasibilityPO == KO
END
&
THEORY ListLocalOperationsX IS
  List_Local_Operations(Implementation(machine_i))==(?)
END
&
THEORY ListLocalInputX END
&
THEORY ListLocalOutputX END
&
THEORY ListLocalHeaderX END
&
THEORY ListLocalPreconditionX END
&
THEORY ListLocalSubstitutionX END
&
THEORY TypingPredicateX IS
  TypingPredicate(Implementation(machine_i))==(elevator_state: ELEVATOR_STATUS & current_floor_value: INTEGER & travel_direction: DIRECTIONS & is_maintenance_key_inserted: BOOL & pending_requests_array: POW(BUTTONS*BOOL) & tested_maintenance_buttons_array: POW(BUTTONS*BOOL) & button_pressed_array: POW(BUTTONS*BOOL) & button_press_timestamps_array: POW(BUTTONS*INTEGER) & total_weight: INTEGER)
END
&
THEORY ImportedVariablesListX END
&
THEORY ListLocalOpInvariantX END
)
