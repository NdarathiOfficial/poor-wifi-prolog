% Facts

wifi_signal(device1, full).
internet_speed(device1, slow).

wifi_signal(device2, full).
internet_speed(device2, fast).

router(device1, home_router).
router(device2, home_router).

connected_devices(home_router, many).
isp_status(home_router, poor).
wifi_interference(home_router, high).
packet_loss(home_router, high).
router_condition(home_router, outdated).

user_experience(device1, buffering).
user_experience(device1, slow_browsing).
user_experience(device1, delayed_video_calls).
% Rules

poor_connection(Device) :-
    wifi_signal(Device, full),
    internet_speed(Device, slow).


slow_due_to_devices(Router) :-
    connected_devices(Router, many).



slow_due_to_isp(Router) :-
    isp_status(Router, poor).



slow_due_to_interference(Router) :-
    wifi_interference(Router, high).



slow_due_to_packet_loss(Router) :-
    packet_loss(Router, high).


slow_due_to_router(Router) :-
    router_condition(Router, outdated).


network_problem(Router) :-
    slow_due_to_devices(Router).

network_problem(Router) :-
    slow_due_to_isp(Router).

network_problem(Router) :-
    slow_due_to_interference(Router).

network_problem(Router) :-
    slow_due_to_packet_loss(Router).

network_problem(Router) :-
    slow_due_to_router(Router).
