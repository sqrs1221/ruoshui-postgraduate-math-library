#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_file="${root_dir}/main.tex"
output_file="${root_dir}/2027考研数学三科完整题目与解析.pdf"

command -v tectonic >/dev/null 2>&1 || {
  echo "需要 Tectonic：请先安装 tectonic。" >&2
  exit 1
}

work_dir="$(mktemp -d "${TMPDIR:-/tmp}/kaoyan-elegantexercise.XXXXXX")"
trap 'rm -rf "${work_dir}"' EXIT

cp "${root_dir}/main.tex" \
   "${root_dir}/elegantexercise.cls" \
   "${root_dir}/exam-zh-choices.sty" \
   "${root_dir}/exam-zh-counter.sty" \
   "${root_dir}/exam-zh-circlednumber.sty" \
   "${root_dir}"/texgyreheros-*.otf \
   "${work_dir}/"

(cd "${work_dir}" && tectonic -X compile --keep-logs -o . main.tex)
cp "${work_dir}/main.pdf" "${output_file}"
echo "已生成：${output_file}"
