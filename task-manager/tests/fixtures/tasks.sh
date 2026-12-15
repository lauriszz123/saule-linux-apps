#!/bin/sh
# Stands in for saule-tasks in the tests. "watch" prints one fixed
# sample (SAULE_TASKS_SAMPLE names which, sample.txt where unset);
# "info" answers for process 990; "signal" and "renice" are written to
# SAULE_TASKS_ASKED, and refused for process 1, which is root's.
here="$(dirname "$0")"
case "$1" in
  info)
    [ "$2" = 990 ] || exit 1
    cat "$here/info.txt"
    ;;
  signal|renice)
    if [ "$2" = 1 ]; then
      echo "Operation not permitted" >&2
      exit 1
    fi
    echo "$*" >> "${SAULE_TASKS_ASKED:-/dev/null}"
    ;;
  *)
    cat "$here/${SAULE_TASKS_SAMPLE:-sample}.txt"
    sleep 30
    ;;
esac
