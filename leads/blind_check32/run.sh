#!/bin/sh
cd /home/claude/HodgeLociCI
L=leads/blind_check32/logs

timeout 1200 nice -n 19 M2 --script leads/blind_check32/bc32.m2 32003 101 2 td > $L/td_101_p32003.log 2>&1
timeout 2400 nice -n 19 M2 --script leads/blind_check32/bc32.m2 32009 202 2 full > $L/full_202_p32009.log 2>&1
timeout 1200 nice -n 19 M2 --script leads/blind_check32/bc32.m2 32003 303 3 full > $L/control_303_p32003.log 2>&1
