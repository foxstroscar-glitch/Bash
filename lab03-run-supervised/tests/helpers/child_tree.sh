#!/usr/bin/env bash
# Создаёт потомка, который пишет PID в файл и продолжает работать.
set -eu
pid_file=$1
sleep 300 &
echo "$!" >"$pid_file"
wait
