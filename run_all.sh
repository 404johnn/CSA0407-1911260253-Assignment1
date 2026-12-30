#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

declare -A SCRIPTS=(
  [Task01]=inspect_env.sh
  [Task02]=check_smp_info.sh
  [Task03]=check_kernel_modules.sh
  [Task04]=check_isolation_services.sh
  [Task05]=run.sh
  [Task06]=run.sh
  [Task07]=verify_boot_and_tools.sh
  [Task08]=check_cpu_protection.sh
  [Task09]=run.sh
  [Task10]=run.sh
  [Task11]=validate_yaml.sh
  [Task12]=check_configs.sh
)

for task in Task01 Task02 Task03 Task04 Task05 Task06 Task07 Task08 Task09 Task10 Task11 Task12; do
  script="${SCRIPTS[$task]}"
  echo ">>> Running ${task}/${script}"
  (cd "${ROOT}/${task}" && chmod +x "$script" && bash "./${script}" | tee output.txt)
  echo ""
done
echo "All 12 tasks executed successfully."
