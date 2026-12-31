#!/usr/bin/env bash
# Supplemental Linux procps sampler. Output goes to stdout.
set -eu
export LC_ALL=C
pid=${1:-}
count=${2:-60}
if [[ ! $pid =~ ^[1-9][0-9]*$ || ! $count =~ ^[1-9][0-9]{0,3}$ ]]; then
    echo 'Usage: bash monitor.sh PID [samples 1..9999]' >&2
    exit 2
fi
printf 'AT PID ELAPSED_S STAT CPU_AVG_PCT MEM_PCT RSS_KiB COMMAND\n'
first=''
for ((i=1; i<=count; i++)); do
    at=$(date -Iseconds)
    if ! row=$(ps -p "$pid" -o lstart=,pid=,etimes=,stat=,pcpu=,pmem=,rss=,comm=); then
        echo "$at NO_SAMPLE PID=$pid" >&2
        exit 1
    fi
    read -r day month num clock year actual elapsed state cpu mem rss name <<< "$row"
    identity="$day $month $num $clock $year $actual"
    if [[ $actual != "$pid" || -z $rss || -n $first && $first != "$identity" ]]; then
        echo "$at CHECK_IDENTITY PID=$pid" >&2
        exit 1
    fi
    first=$identity
    printf '%s %s %s %s %s %s %s %s\n' "$at" "$actual" "$elapsed" "$state" "$cpu" "$mem" "$rss" "$name"
    if [[ $state == Z* ]]; then
        echo "$at ZOMBIE PID=$pid" >&2
        exit 1
    fi
    if ((i < count)); then sleep 1; fi
done
