#!/bin/sh
set -eu
project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
class_file="$project_dir/../../vendor/elegantbook/4.7/elegantbook.cls"
output_file=${1:-"$project_dir/main.pdf"}
case "$output_file" in /*) ;; *) output_file="$(pwd)/$output_file" ;; esac
[ -f "$class_file" ] || { printf '%s\n' "ElegantBook 4.7 class not found: $class_file" >&2; exit 1; }
work_dir=$(mktemp -d "${TMPDIR:-/tmp}/kaoyan-elegant.XXXXXXXX")
trap 'rm -rf -- "$work_dir"' EXIT HUP INT TERM
cp "$project_dir/main.tex" "$project_dir/exam-zh-choices.sty" "$project_dir/exam-zh-counter.sty" "$project_dir/exam-zh-circlednumber.sty" "$class_file" "$work_dir/"
(cd "$work_dir" && tectonic -X compile main.tex)
cp "$work_dir/main.pdf" "$output_file"
printf 'PDF: %s\n' "$output_file"
