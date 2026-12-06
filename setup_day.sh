#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: ./setup_day.sh [DAY [YEAR]]"
  echo "In December, DAY and YEAR default to today; otherwise both are required"
  exit 1
}

# Puzzles unlock at midnight US Eastern time, so use that for "today"
today=$(TZ=America/New_York date +%Y-%m-%d)
current_year=${today%%-*}
current_month=$(echo "$today" | cut -d- -f2)
current_day=${today##*-}

if [ "$#" -gt 2 ]
then
  usage
fi

if [ "$#" -lt 2 ] && [ "$current_month" != "12" ]
then
  echo "It's not December, so both DAY and YEAR are required"
  usage
fi

day_arg=${1:-$current_day}
[[ $day_arg =~ ^[0-9]+$ ]] || usage
day=$((10#$day_arg))
year=${2:-$current_year}
[[ $year =~ ^[0-9]{4}$ ]] || usage

# Advent of Code has 12 puzzles from 2025 onwards, 25 before that
if [ "$year" -ge 2025 ]
then
  max_day=12
else
  max_day=25
fi

if [ "$day" -lt 1 ] || [ "$day" -gt "$max_day" ]
then
  if [ "$#" -eq 0 ]
  then
    echo "There's no puzzle today (only days 1-$max_day in $year); pass DAY and YEAR"
  else
    echo "DAY must be between 1 and $max_day for $year"
  fi
  exit 1
fi

cd "$(dirname "$0")"

echo "Creating files for $year day $day"

padded_day=$(printf "%02d" "${day}")

mkdir -p main/year${year}/resources/
mkdir -p tests/year${year}/resources/

# Fill in a template, leaving any existing file alone
render() {
  local template=$1 target=$2
  if [ -e "$target" ]
  then
    echo "Skipping $target (already exists)"
  else
    sed -e "s/{{PADDED_DAY}}/${padded_day}/g" -e "s/{{YEAR}}/${year}/g" "$template" > "$target"
    echo "Created $target"
  fi
}

render template/main_template.txt main/year${year}/day_${padded_day}.py
render template/test_template.txt tests/year${year}/${year}_${padded_day}_test.py

touch tests/year${year}/resources/day${padded_day}.txt

input_file=main/year${year}/resources/day${padded_day}-01.txt
if [ -s "$input_file" ]
then
  echo "Skipping $input_file (already exists)"
else
  if [ ! -f .session ]
  then
    echo "No .session file found; save your Advent of Code session cookie to .session"
    exit 1
  fi
  session=$(tr -d '[:space:]' < .session)

  # Download to a temp file so a failed request doesn't leave an error page as the input
  tmp_file=$(mktemp)
  trap 'rm -f "$tmp_file"' EXIT
  if ! curl -fsS \
    -A "github.com/jswarburton/advent-of-code via setup_day.sh" \
    --cookie "session=${session}" \
    "https://adventofcode.com/${year}/day/${day}/input" -o "$tmp_file"
  then
    echo "Failed to download input (puzzle not unlocked yet, or session expired?)"
    exit 1
  fi
  mv "$tmp_file" "$input_file"
  echo "Downloaded $input_file"
fi

echo "Successfully created files"
