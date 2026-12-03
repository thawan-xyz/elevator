Normalised(
THEORY MagicNumberX IS
  MagicNumber(Implementation(timer_i))==(3.5)
END
&
THEORY UpperLevelX IS
  First_Level(Implementation(timer_i))==(Machine(timer));
  Level(Implementation(timer_i))==(1);
  Upper_Level(Implementation(timer_i))==(Machine(timer))
END
&
THEORY LoadedStructureX IS
  Implementation(timer_i)
END
&
THEORY ListSeesX IS
  List_Sees(Implementation(timer_i))==(?)
END
&
THEORY ListIncludesX IS
  List_Includes(Implementation(timer_i))==(machine);
  Inherited_List_Includes(Implementation(timer_i))==(machine)
END
&
THEORY ListPromotesX IS
  List_Promotes(Implementation(timer_i))==(board_passenger,disembark_passenger,insert_maintenance_key,remove_key,open_door)
END
&
THEORY ListExtendsX IS
  List_Extends(Implementation(timer_i))==(?)
END
&
THEORY ListVariablesX IS
  External_Context_List_Variables(Implementation(timer_i))==(?);
  Context_List_Variables(Implementation(timer_i))==(?);
  Abstract_List_Variables(Implementation(timer_i))==(movement_duration,door_open_duration,global_time,is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights);
  Local_List_Variables(Implementation(timer_i))==(?);
  List_Variables(Implementation(timer_i))==(is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights);
  External_List_Variables(Implementation(timer_i))==(is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights)
END
&
THEORY ListVisibleVariablesX IS
  Inherited_List_VisibleVariables(Implementation(timer_i))==(elevator_state);
  Abstract_List_VisibleVariables(Implementation(timer_i))==(elevator_state);
  External_List_VisibleVariables(Implementation(timer_i))==(elevator_state);
  Expanded_List_VisibleVariables(Implementation(timer_i))==(elevator_state);
  List_VisibleVariables(Implementation(timer_i))==(movement_duration,door_open_duration,global_time_value);
  Internal_List_VisibleVariables(Implementation(timer_i))==(movement_duration,door_open_duration,global_time_value)
END
&
THEORY ListInvariantX IS
  Gluing_Seen_List_Invariant(Implementation(timer_i))==(btrue);
  Abstract_List_Invariant(Implementation(timer_i))==(global_time: NATURAL & door_open_duration: 0..119 & movement_duration: 0..4 & ran(button_press_timestamps) <: 0..global_time & passenger_weights: seq(NATURAL) & current_floor: NATURAL & current_floor: LEVELS & travel_direction: DIRECTIONS & elevator_state: ELEVATOR_STATUS & pending_requests <: BUTTONS & pending_requests: FIN(BUTTONS) & tested_maintenance_buttons <: BUTTONS & button_press_timestamps: BUTTONS +-> NATURAL & (current_floor = 0 => travel_direction = UP) & (current_floor = 2 => travel_direction = DOWN) & is_maintenance_key_inserted: BOOL);
  Expanded_List_Invariant(Implementation(timer_i))==(passenger_weights: seq(NATURAL) & current_floor: NATURAL & current_floor: LEVELS & travel_direction: DIRECTIONS & elevator_state: ELEVATOR_STATUS & pending_requests <: BUTTONS & pending_requests: FIN(BUTTONS) & tested_maintenance_buttons <: BUTTONS & button_press_timestamps: BUTTONS +-> NATURAL & (current_floor = 0 => travel_direction = UP) & (current_floor = 2 => travel_direction = DOWN) & is_maintenance_key_inserted: BOOL);
  Context_List_Invariant(Implementation(timer_i))==(btrue);
  List_Invariant(Implementation(timer_i))==(global_time_value: NAT & global_time_value = global_time & door_open_duration: 0..119 & movement_duration: 0..4)
END
&
THEORY ListAssertionsX IS
  Abstract_List_Assertions(Implementation(timer_i))==(btrue);
  Expanded_List_Assertions(Implementation(timer_i))==(btrue);
  Context_List_Assertions(Implementation(timer_i))==(btrue);
  List_Assertions(Implementation(timer_i))==(btrue)
END
&
THEORY ListCoverageX IS
  List_Coverage(Implementation(timer_i))==(btrue)
END
&
THEORY ListExclusivityX IS
  List_Exclusivity(Implementation(timer_i))==(btrue)
END
&
THEORY ListInitialisationX IS
  Expanded_List_Initialisation(Implementation(timer_i))==(passenger_weights,current_floor,travel_direction,elevator_state,pending_requests,tested_maintenance_buttons,button_press_timestamps,is_maintenance_key_inserted:=<>,0,UP,OPEN,{},{},{},FALSE;(0: INT | global_time_value:=0);(0: INT | door_open_duration:=0);(0: INT | movement_duration:=0));
  Context_List_Initialisation(Implementation(timer_i))==(skip);
  List_Initialisation(Implementation(timer_i))==(global_time_value:=0;door_open_duration:=0;movement_duration:=0)
END
&
THEORY ListParametersX IS
  List_Parameters(Implementation(timer_i))==(?)
END
&
THEORY ListInstanciatedParametersX IS
  List_Instanciated_Parameters(Implementation(timer_i),Machine(machine))==(?)
END
&
THEORY ListConstraintsX IS
  List_Constraints(Implementation(timer_i),Machine(machine))==(btrue);
  List_Constraints(Implementation(timer_i))==(btrue);
  List_Context_Constraints(Implementation(timer_i))==(btrue)
END
&
THEORY ListOperationsX IS
  Internal_List_Operations(Implementation(timer_i))==(tick,press_button,release_button,close_door,update_counters,board_passenger,disembark_passenger,insert_maintenance_key,remove_key,open_door);
  List_Operations(Implementation(timer_i))==(tick,press_button,release_button,close_door,update_counters,board_passenger,disembark_passenger,insert_maintenance_key,remove_key,open_door)
END
&
THEORY ListInputX IS
  List_Input(Implementation(timer_i),open_door)==(?);
  List_Input(Implementation(timer_i),remove_key)==(?);
  List_Input(Implementation(timer_i),insert_maintenance_key)==(?);
  List_Input(Implementation(timer_i),disembark_passenger)==(weight);
  List_Input(Implementation(timer_i),board_passenger)==(weight);
  List_Input(Implementation(timer_i),tick)==(?);
  List_Input(Implementation(timer_i),press_button)==(button);
  List_Input(Implementation(timer_i),release_button)==(button);
  List_Input(Implementation(timer_i),close_door)==(?);
  List_Input(Implementation(timer_i),update_counters)==(?)
END
&
THEORY ListOutputX IS
  List_Output(Implementation(timer_i),open_door)==(?);
  List_Output(Implementation(timer_i),remove_key)==(?);
  List_Output(Implementation(timer_i),insert_maintenance_key)==(?);
  List_Output(Implementation(timer_i),disembark_passenger)==(?);
  List_Output(Implementation(timer_i),board_passenger)==(?);
  List_Output(Implementation(timer_i),tick)==(?);
  List_Output(Implementation(timer_i),press_button)==(?);
  List_Output(Implementation(timer_i),release_button)==(?);
  List_Output(Implementation(timer_i),close_door)==(?);
  List_Output(Implementation(timer_i),update_counters)==(?)
END
&
THEORY ListHeaderX IS
  List_Header(Implementation(timer_i),open_door)==(open_door);
  List_Header(Implementation(timer_i),remove_key)==(remove_key);
  List_Header(Implementation(timer_i),insert_maintenance_key)==(insert_maintenance_key);
  List_Header(Implementation(timer_i),disembark_passenger)==(disembark_passenger(weight));
  List_Header(Implementation(timer_i),board_passenger)==(board_passenger(weight));
  List_Header(Implementation(timer_i),tick)==(tick);
  List_Header(Implementation(timer_i),press_button)==(press_button(button));
  List_Header(Implementation(timer_i),release_button)==(release_button(button));
  List_Header(Implementation(timer_i),close_door)==(close_door);
  List_Header(Implementation(timer_i),update_counters)==(update_counters)
END
&
THEORY ListPreconditionX IS
  Own_Precondition(Implementation(timer_i),open_door)==(elevator_state = IDLE);
  List_Precondition(Implementation(timer_i),open_door)==(elevator_state = IDLE);
  Own_Precondition(Implementation(timer_i),remove_key)==(is_maintenance_key_inserted = TRUE);
  List_Precondition(Implementation(timer_i),remove_key)==(is_maintenance_key_inserted = TRUE);
  Own_Precondition(Implementation(timer_i),insert_maintenance_key)==(is_maintenance_key_inserted = FALSE & elevator_state = BROKEN);
  List_Precondition(Implementation(timer_i),insert_maintenance_key)==(is_maintenance_key_inserted = FALSE & elevator_state = BROKEN);
  Own_Precondition(Implementation(timer_i),disembark_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & weight: ran(passenger_weights));
  List_Precondition(Implementation(timer_i),disembark_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & weight: ran(passenger_weights));
  Own_Precondition(Implementation(timer_i),board_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT);
  List_Precondition(Implementation(timer_i),board_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT);
  Own_Precondition(Implementation(timer_i),tick)==(btrue);
  List_Precondition(Implementation(timer_i),tick)==(btrue);
  Own_Precondition(Implementation(timer_i),press_button)==(btrue);
  List_Precondition(Implementation(timer_i),press_button)==(button: BUTTONS & button/:dom(button_press_timestamps) & global_time: NAT);
  Own_Precondition(Implementation(timer_i),release_button)==(btrue);
  List_Precondition(Implementation(timer_i),release_button)==(button: BUTTONS & button: dom(button_press_timestamps) & global_time: NAT);
  Own_Precondition(Implementation(timer_i),close_door)==(btrue);
  List_Precondition(Implementation(timer_i),close_door)==(elevator_state = OPEN);
  Own_Precondition(Implementation(timer_i),update_counters)==(btrue);
  List_Precondition(Implementation(timer_i),update_counters)==(btrue)
END
&
THEORY ListSubstitutionX IS
  Expanded_List_Substitution(Implementation(timer_i),update_counters)==(btrue | elevator_state = OPEN & door_open_duration<119 ==> (door_open_duration+1: INT & door_open_duration: INT & 1: INT | door_open_duration:=door_open_duration+1) [] not(elevator_state = OPEN & door_open_duration<119) ==> (elevator_state/=OPEN or door_open_duration>=119 ==> (0: INT | door_open_duration:=0) [] not(elevator_state/=OPEN or door_open_duration>=119) ==> skip);(elevator_state = MOVING & movement_duration<4 ==> (movement_duration+1: INT & movement_duration: INT & 1: INT | movement_duration:=movement_duration+1) [] not(elevator_state = MOVING & movement_duration<4) ==> (elevator_state/=MOVING or movement_duration>=4 ==> (0: INT | movement_duration:=0) [] not(elevator_state/=MOVING or movement_duration>=4) ==> skip)));
  Expanded_List_Substitution(Implementation(timer_i),close_door)==(elevator_state = OPEN | (elevator_state = OPEN | elevator_state:=IDLE);(0: INT | door_open_duration:=0));
  Expanded_List_Substitution(Implementation(timer_i),release_button)==(button: BUTTONS & button: dom(button_press_timestamps) & global_time: NAT & button: BUTTONS & button: dom(button_press_timestamps) & global_time_value: NAT | elevator_state = MAINTENANCE ==> tested_maintenance_buttons:=tested_maintenance_buttons\/{button} [] not(elevator_state = MAINTENANCE) ==> (global_time_value-button_press_timestamps(button)>=3 ==> pending_requests:=pending_requests-{button} [] not(global_time_value-button_press_timestamps(button)>=3) ==> pending_requests:=pending_requests\/{button}) || button_press_timestamps:={button}<<|button_press_timestamps);
  Expanded_List_Substitution(Implementation(timer_i),press_button)==(button: BUTTONS & button/:dom(button_press_timestamps) & global_time: NAT & button: BUTTONS & button/:dom(button_press_timestamps) & global_time_value: NAT | button_press_timestamps:=button_press_timestamps<+{button|->global_time_value});
  Expanded_List_Substitution(Implementation(timer_i),tick)==(btrue | @(door_expired,movement_done).(door_expired:=bool(door_open_duration>=119);movement_done:=bool(movement_duration>=4);(global_time_value+1: INT & global_time_value: INT & 1: INT | global_time_value:=global_time_value+1);(btrue | @(door_open_duration$1,movement_duration$1).(door_open_duration$1: 0..119 & movement_duration$1: 0..4 & (elevator_state = OPEN & door_open_duration<119 => door_open_duration$1 = door_open_duration+1) & (not(elevator_state = OPEN & door_open_duration<119) => door_open_duration$1 = 0) & (elevator_state = MOVING & movement_duration<4 => movement_duration$1 = movement_duration+1) & (not(elevator_state = MOVING & movement_duration<4) => movement_duration$1 = 0) ==> door_open_duration,movement_duration:=door_open_duration$1,movement_duration$1));(door_expired: BOOL & movement_done: BOOL | tested_maintenance_buttons:={} || @served.(served = SERVED[{current_floor|->travel_direction}] ==> (elevator_state = OPEN & door_expired = TRUE ==> elevator_state:=BROKEN [] not(elevator_state = OPEN & door_expired = TRUE) ==> (elevator_state = MOVING & movement_done = TRUE ==> (pending_requests/\served/={} ==> elevator_state,pending_requests:=OPEN,pending_requests-served [] not(pending_requests/\served/={}) ==> elevator_state:=IDLE) [] not(elevator_state = MOVING & movement_done = TRUE) ==> (elevator_state = IDLE & pending_requests/\served/={} ==> elevator_state,pending_requests:=OPEN,pending_requests-served [] not(elevator_state = IDLE & pending_requests/\served/={}) ==> (elevator_state = IDLE & SIGMA(idx).(idx: dom(passenger_weights) | passenger_weights(idx))<=MAX_CAPACITY ==> (current_floor = 0 & pending_requests-{L0,UP0}/={} ==> elevator_state,current_floor:=MOVING,1 [] not(current_floor = 0 & pending_requests-{L0,UP0}/={}) ==> (current_floor = 2 & pending_requests-{L2,DOWN2}/={} ==> elevator_state,current_floor:=MOVING,1 [] not(current_floor = 2 & pending_requests-{L2,DOWN2}/={}) ==> (current_floor = 1 & travel_direction = UP & pending_requests/\{L2,DOWN2}/={} ==> elevator_state,current_floor,travel_direction:=MOVING,2,DOWN [] not(current_floor = 1 & travel_direction = UP & pending_requests/\{L2,DOWN2}/={}) ==> (current_floor = 1 & travel_direction = DOWN & pending_requests/\{L0,UP0}/={} ==> elevator_state,current_floor,travel_direction:=MOVING,0,UP [] not(current_floor = 1 & travel_direction = DOWN & pending_requests/\{L0,UP0}/={}) ==> (current_floor = 1 & travel_direction = UP & DOWN1: pending_requests ==> travel_direction:=DOWN [] not(current_floor = 1 & travel_direction = UP & DOWN1: pending_requests) ==> (current_floor = 1 & travel_direction = DOWN & UP1: pending_requests ==> travel_direction:=UP [] not(current_floor = 1 & travel_direction = DOWN & UP1: pending_requests) ==> (current_floor = 1 & pending_requests/\{L0,UP0}/={} ==> elevator_state,current_floor,travel_direction:=MOVING,0,UP [] not(current_floor = 1 & pending_requests/\{L0,UP0}/={}) ==> (current_floor = 1 & pending_requests/\{L2,DOWN2}/={} ==> elevator_state,current_floor,travel_direction:=MOVING,2,DOWN [] not(current_floor = 1 & pending_requests/\{L2,DOWN2}/={}) ==> skip)))))))) [] not(elevator_state = IDLE & SIGMA(idx).(idx: dom(passenger_weights) | passenger_weights(idx))<=MAX_CAPACITY) ==> skip))))))));
  List_Substitution(Implementation(timer_i),open_door)==(elevator_state:=OPEN || pending_requests:=pending_requests-SERVED[{current_floor|->travel_direction}]);
  Expanded_List_Substitution(Implementation(timer_i),open_door)==(elevator_state = IDLE | elevator_state,pending_requests:=OPEN,pending_requests-SERVED[{current_floor|->travel_direction}]);
  List_Substitution(Implementation(timer_i),remove_key)==(is_maintenance_key_inserted:=FALSE || elevator_state:=OPEN);
  Expanded_List_Substitution(Implementation(timer_i),remove_key)==(is_maintenance_key_inserted = TRUE | is_maintenance_key_inserted,elevator_state:=FALSE,OPEN);
  List_Substitution(Implementation(timer_i),insert_maintenance_key)==(is_maintenance_key_inserted:=TRUE || elevator_state:=MAINTENANCE || pending_requests:={} || button_press_timestamps:={});
  Expanded_List_Substitution(Implementation(timer_i),insert_maintenance_key)==(is_maintenance_key_inserted = FALSE & elevator_state = BROKEN | is_maintenance_key_inserted,elevator_state,pending_requests,button_press_timestamps:=TRUE,MAINTENANCE,{},{});
  List_Substitution(Implementation(timer_i),disembark_passenger)==(ANY idx WHERE idx: dom(passenger_weights) & passenger_weights(idx) = weight THEN passenger_weights:=passenger_weights/|\idx-1^(passenger_weights\|/idx) END);
  Expanded_List_Substitution(Implementation(timer_i),disembark_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT & weight: ran(passenger_weights) | @idx.(idx: dom(passenger_weights) & passenger_weights(idx) = weight ==> passenger_weights:=passenger_weights/|\idx-1^(passenger_weights\|/idx)));
  List_Substitution(Implementation(timer_i),board_passenger)==(passenger_weights:=passenger_weights<-weight);
  Expanded_List_Substitution(Implementation(timer_i),board_passenger)==(elevator_state/:{IDLE,MOVING} & weight: NAT | passenger_weights:=passenger_weights<-weight);
  List_Substitution(Implementation(timer_i),tick)==(VAR door_expired,movement_done IN door_expired:=bool(door_open_duration>=119);movement_done:=bool(movement_duration>=4);global_time_value:=global_time_value+1;update_counters;time_step(door_expired,movement_done) END);
  List_Substitution(Implementation(timer_i),press_button)==(press_button_at(button,global_time_value));
  List_Substitution(Implementation(timer_i),release_button)==(release_button_at(button,global_time_value));
  List_Substitution(Implementation(timer_i),close_door)==(shut_door;door_open_duration:=0);
  List_Substitution(Implementation(timer_i),update_counters)==(IF elevator_state = OPEN & door_open_duration<119 THEN door_open_duration:=door_open_duration+1 ELSIF elevator_state/=OPEN or door_open_duration>=119 THEN door_open_duration:=0 END;IF elevator_state = MOVING & movement_duration<4 THEN movement_duration:=movement_duration+1 ELSIF elevator_state/=MOVING or movement_duration>=4 THEN movement_duration:=0 END)
END
&
THEORY ListConstantsX IS
  List_Valuable_Constants(Implementation(timer_i))==(LEVELS,MAX_CAPACITY);
  Inherited_List_Constants(Implementation(timer_i))==(LEVELS,MAX_CAPACITY);
  List_Constants(Implementation(timer_i))==(?)
END
&
THEORY ListSetsX IS
  Set_Definition(Implementation(timer_i),BUTTONS)==({L0,L1,L2,UP0,UP1,DOWN1,DOWN2});
  Context_List_Enumerated(Implementation(timer_i))==(?);
  Context_List_Defered(Implementation(timer_i))==(?);
  Context_List_Sets(Implementation(timer_i))==(?);
  List_Own_Enumerated(Implementation(timer_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  List_Valuable_Sets(Implementation(timer_i))==(?);
  Inherited_List_Enumerated(Implementation(timer_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  Inherited_List_Defered(Implementation(timer_i))==(?);
  Inherited_List_Sets(Implementation(timer_i))==(DIRECTIONS,ELEVATOR_STATUS,BUTTONS);
  List_Enumerated(Implementation(timer_i))==(?);
  List_Defered(Implementation(timer_i))==(?);
  List_Sets(Implementation(timer_i))==(?);
  Set_Definition(Implementation(timer_i),ELEVATOR_STATUS)==({OPEN,IDLE,MOVING,BROKEN,MAINTENANCE});
  Set_Definition(Implementation(timer_i),DIRECTIONS)==({UP,DOWN});
  Set_Definition(Implementation(timer_i),BUTTONS)==({L0,L1,L2,UP0,UP1,DOWN1,DOWN2});
  Set_Definition(Implementation(timer_i),ELEVATOR_STATUS)==({OPEN,IDLE,MOVING,BROKEN,MAINTENANCE});
  Set_Definition(Implementation(timer_i),DIRECTIONS)==({UP,DOWN})
END
&
THEORY ListHiddenConstantsX IS
  Abstract_List_HiddenConstants(Implementation(timer_i))==(SERVED);
  Expanded_List_HiddenConstants(Implementation(timer_i))==(SERVED);
  List_HiddenConstants(Implementation(timer_i))==(?);
  External_List_HiddenConstants(Implementation(timer_i))==(SERVED)
END
&
THEORY ListPropertiesX IS
  Abstract_List_Properties(Implementation(timer_i))==(LEVELS = 0..2 & MAX_CAPACITY = 450 & SERVED: LEVELS*DIRECTIONS <-> BUTTONS & SERVED = {0|->UP|->L0,0|->UP|->UP0,0|->DOWN|->L0,0|->DOWN|->UP0,1|->UP|->L1,1|->UP|->UP1,1|->DOWN|->L1,1|->DOWN|->DOWN1,2|->UP|->L2,2|->UP|->DOWN2,2|->DOWN|->L2,2|->DOWN|->DOWN2} & DIRECTIONS: FIN(INTEGER) & not(DIRECTIONS = {}) & ELEVATOR_STATUS: FIN(INTEGER) & not(ELEVATOR_STATUS = {}) & BUTTONS: FIN(INTEGER) & not(BUTTONS = {}));
  Context_List_Properties(Implementation(timer_i))==(btrue);
  Inherited_List_Properties(Implementation(timer_i))==(LEVELS = 0..2 & MAX_CAPACITY = 450 & SERVED: LEVELS*DIRECTIONS <-> BUTTONS & SERVED = {0|->UP|->L0,0|->UP|->UP0,0|->DOWN|->L0,0|->DOWN|->UP0,1|->UP|->L1,1|->UP|->UP1,1|->DOWN|->L1,1|->DOWN|->DOWN1,2|->UP|->L2,2|->UP|->DOWN2,2|->DOWN|->L2,2|->DOWN|->DOWN2} & DIRECTIONS: FIN(INTEGER) & not(DIRECTIONS = {}) & ELEVATOR_STATUS: FIN(INTEGER) & not(ELEVATOR_STATUS = {}) & BUTTONS: FIN(INTEGER) & not(BUTTONS = {}));
  List_Properties(Implementation(timer_i))==(btrue)
END
&
THEORY ListValuesX IS
  Values_Subs(Implementation(timer_i))==(aa: aa);
  List_Values(Implementation(timer_i))==(?)
END
&
THEORY ListSeenInfoX END
&
THEORY ListIncludedOperationsX IS
  List_Included_Operations(Implementation(timer_i),Machine(machine))==(time_step,board_passenger,disembark_passenger,press_button_at,release_button_at,insert_maintenance_key,remove_key,open_door,shut_door)
END
&
THEORY InheritedEnvX IS
  Operations(Implementation(timer_i))==(Type(board_passenger) == Cst(No_type,btype(INTEGER,?,?));Type(disembark_passenger) == Cst(No_type,btype(INTEGER,?,?));Type(insert_maintenance_key) == Cst(No_type,No_type);Type(remove_key) == Cst(No_type,No_type);Type(open_door) == Cst(No_type,No_type);Type(close_door) == Cst(No_type,No_type);Type(release_button) == Cst(No_type,etype(BUTTONS,?,?));Type(press_button) == Cst(No_type,etype(BUTTONS,?,?));Type(tick) == Cst(No_type,No_type));
  VisibleVariables(Implementation(timer_i))==(Type(elevator_state) == Mvv(etype(ELEVATOR_STATUS,?,?));Type(global_time_value) == Mvv(btype(INTEGER,?,?));Type(door_open_duration) == Mvv(btype(INTEGER,?,?));Type(movement_duration) == Mvv(btype(INTEGER,?,?)));
  Constants(Implementation(timer_i))==(Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L0) == Cst(etype(BUTTONS,0,6));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(UP) == Cst(etype(DIRECTIONS,0,1)))
END
&
THEORY ListVisibleStaticX IS
  List_Constants(Implementation(timer_i),Machine(machine))==(LEVELS,MAX_CAPACITY);
  List_Constants_Env(Implementation(timer_i),Machine(machine))==(Type(UP) == Cst(etype(DIRECTIONS,0,1));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(L0) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?)));
  Enumerate_Definition(Implementation(timer_i),Machine(machine),BUTTONS)==({L0,L1,L2,UP0,UP1,DOWN1,DOWN2});
  Enumerate_Definition(Implementation(timer_i),Machine(machine),ELEVATOR_STATUS)==({OPEN,IDLE,MOVING,BROKEN,MAINTENANCE});
  Enumerate_Definition(Implementation(timer_i),Machine(machine),DIRECTIONS)==({UP,DOWN})
END
&
THEORY ListOfIdsX IS
  List_Of_Ids(Implementation(timer_i)) == (? | LEVELS,MAX_CAPACITY,DIRECTIONS,ELEVATOR_STATUS,BUTTONS,UP,DOWN,OPEN,IDLE,MOVING,BROKEN,MAINTENANCE,L0,L1,L2,UP0,UP1,DOWN1,DOWN2 | ? | is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights | tick,press_button,release_button,close_door,update_counters,refinement_of_update_counters | ? | imported(Machine(machine)) | ? | timer_i);
  List_Of_HiddenCst_Ids(Implementation(timer_i)) == (? | SERVED);
  List_Of_VisibleCst_Ids(Implementation(timer_i)) == (LEVELS,MAX_CAPACITY);
  List_Of_VisibleVar_Ids(Implementation(timer_i)) == (movement_duration,door_open_duration,global_time_value | elevator_state);
  List_Of_Ids_SeenBNU(Implementation(timer_i)) == (?: ?);
  List_Of_Ids(Machine(machine)) == (LEVELS,MAX_CAPACITY,DIRECTIONS,ELEVATOR_STATUS,BUTTONS,UP,DOWN,OPEN,IDLE,MOVING,BROKEN,MAINTENANCE,L0,L1,L2,UP0,UP1,DOWN1,DOWN2 | ? | is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights | ? | time_step,board_passenger,disembark_passenger,press_button_at,release_button_at,insert_maintenance_key,remove_key,open_door,shut_door | ? | ? | ? | machine);
  List_Of_HiddenCst_Ids(Machine(machine)) == (SERVED | ?);
  List_Of_VisibleCst_Ids(Machine(machine)) == (LEVELS,MAX_CAPACITY);
  List_Of_VisibleVar_Ids(Machine(machine)) == (elevator_state | ?);
  List_Of_Ids_SeenBNU(Machine(machine)) == (?: ?)
END
&
THEORY SetsEnvX IS
  Sets(Implementation(timer_i)) == (Type(BUTTONS) == Cst(SetOf(etype(BUTTONS,0,6)));Type(ELEVATOR_STATUS) == Cst(SetOf(etype(ELEVATOR_STATUS,0,4)));Type(DIRECTIONS) == Cst(SetOf(etype(DIRECTIONS,0,1)));Type(DIRECTIONS) == Cst(SetOf(etype(DIRECTIONS,0,1)));Type(ELEVATOR_STATUS) == Cst(SetOf(etype(ELEVATOR_STATUS,0,4)));Type(BUTTONS) == Cst(SetOf(etype(BUTTONS,0,6))))
END
&
THEORY ConstantsEnvX IS
  Constants(Implementation(timer_i)) == (Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L0) == Cst(etype(BUTTONS,0,6));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(UP) == Cst(etype(DIRECTIONS,0,1));Type(UP) == Cst(etype(DIRECTIONS,0,1));Type(DOWN) == Cst(etype(DIRECTIONS,0,1));Type(OPEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(IDLE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MOVING) == Cst(etype(ELEVATOR_STATUS,0,4));Type(BROKEN) == Cst(etype(ELEVATOR_STATUS,0,4));Type(MAINTENANCE) == Cst(etype(ELEVATOR_STATUS,0,4));Type(L0) == Cst(etype(BUTTONS,0,6));Type(L1) == Cst(etype(BUTTONS,0,6));Type(L2) == Cst(etype(BUTTONS,0,6));Type(UP0) == Cst(etype(BUTTONS,0,6));Type(UP1) == Cst(etype(BUTTONS,0,6));Type(DOWN1) == Cst(etype(BUTTONS,0,6));Type(DOWN2) == Cst(etype(BUTTONS,0,6));Type(LEVELS) == Cst(SetOf(btype(INTEGER,"[LEVELS","]LEVELS")));Type(MAX_CAPACITY) == Cst(btype(INTEGER,?,?)))
END
&
THEORY VisibleVariablesEnvX IS
  VisibleVariables(Implementation(timer_i)) == (Type(movement_duration) == Mvv(btype(INTEGER,?,?));Type(door_open_duration) == Mvv(btype(INTEGER,?,?));Type(global_time_value) == Mvv(btype(INTEGER,?,?));Type(elevator_state) == Mvv(etype(ELEVATOR_STATUS,?,?)))
END
&
THEORY VariablesLocEnvX IS
  Variables_Loc(Implementation(timer_i),tick, 1) == (Type(door_expired) == Lvl(btype(BOOL,?,?));Type(movement_done) == Lvl(btype(BOOL,?,?)))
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
  List_Local_Operations(Implementation(timer_i))==(update_counters)
END
&
THEORY ListLocalInputX IS
  List_Local_Input(Implementation(timer_i),update_counters)==(?)
END
&
THEORY ListLocalOutputX IS
  List_Local_Output(Implementation(timer_i),update_counters)==(?)
END
&
THEORY ListLocalHeaderX IS
  List_Local_Header(Implementation(timer_i),update_counters)==(update_counters)
END
&
THEORY ListLocalPreconditionX IS
  List_Local_Precondition(Implementation(timer_i),update_counters)==(btrue)
END
&
THEORY ListLocalSubstitutionX IS
  Expanded_List_Local_Substitution(Implementation(timer_i),update_counters)==(btrue | @(door_open_duration$1,movement_duration$1).(door_open_duration$1: 0..119 & movement_duration$1: 0..4 & (elevator_state = OPEN & door_open_duration<119 => door_open_duration$1 = door_open_duration+1) & (not(elevator_state = OPEN & door_open_duration<119) => door_open_duration$1 = 0) & (elevator_state = MOVING & movement_duration<4 => movement_duration$1 = movement_duration+1) & (not(elevator_state = MOVING & movement_duration<4) => movement_duration$1 = 0) ==> door_open_duration,movement_duration:=door_open_duration$1,movement_duration$1));
  List_Local_Substitution(Implementation(timer_i),update_counters)==(door_open_duration,movement_duration: (door_open_duration: 0..119 & movement_duration: 0..4 & (elevator_state = OPEN & door_open_duration$0<119 => door_open_duration = door_open_duration$0+1) & (not(elevator_state = OPEN & door_open_duration$0<119) => door_open_duration = 0) & (elevator_state = MOVING & movement_duration$0<4 => movement_duration = movement_duration$0+1) & (not(elevator_state = MOVING & movement_duration$0<4) => movement_duration = 0)))
END
&
THEORY TypingPredicateX IS
  TypingPredicate(Implementation(timer_i))==(elevator_state: ELEVATOR_STATUS & global_time_value: INTEGER & door_open_duration: INTEGER & movement_duration: INTEGER)
END
&
THEORY ImportedVariablesListX IS
  ImportedVariablesList(Implementation(timer_i),Machine(machine))==(is_maintenance_key_inserted,button_press_timestamps,tested_maintenance_buttons,pending_requests,travel_direction,current_floor,passenger_weights);
  ImportedVisVariablesList(Implementation(timer_i),Machine(machine))==(elevator_state)
END
&
THEORY ListLocalOpInvariantX IS
  LocalOp_Expanded_Invariant(Implementation(timer_i),update_counters)==(btrue)
END
)
