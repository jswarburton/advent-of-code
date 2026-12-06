#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: ./setup_day.sh <DAY_NUMBER> [YEAR]"
  echo "YEAR defaults to the current year"
  exit 1
}

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]
then
  usage
fi

[[ $1 =~ ^[0-9]+$ ]] || usage
day=$((10#$1))
year=${2:-$(date +%Y)}
[[ $year =~ ^[0-9]{4}$ ]] || usage

if [ "$day" -lt 1 ] || [ "$day" -gt 25 ]
then
  echo "DAY_NUMBER must be between 1 and 25"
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
