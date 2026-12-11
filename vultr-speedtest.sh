#!/usr/bin/env bash
# Vultr VPS 各机房测速：一条命令 ping 全部 33 个机房，按延迟排好序；可选测下载速度
# 用法：
#   bash vultr-speedtest.sh                 测 targets.txt 里的全部机房（每个 ping 5 次）
#   bash vultr-speedtest.sh -q              只测离中国大陆近的 7 个：东京、大阪、首尔、新加坡、洛杉矶、硅谷、西雅图
#   bash vultr-speedtest.sh -a 欧洲         只测一个地区（亚洲、大洋洲、北美、欧洲、南美、非洲）
#   bash vultr-speedtest.sh -d              ping 完再对延迟最低的 3 个机房各测 10 秒下载速度（会用掉几十到几百 MB 流量）
#   bash vultr-speedtest.sh -c 10           每个机房 ping 10 次
#   bash vultr-speedtest.sh -m              结果按 Markdown 表格输出，方便贴给别人看
#   bash vultr-speedtest.sh 你的服务器IP    只测你自己的服务器（可以写多个 IP）
# 只用系统自带的 ping 和 curl，不安装任何东西，不改系统设置。支持 Linux 和 macOS。
set -u

COUNT=5
TIMEOUT=3
MARKDOWN=0
QUICK=0
AREA=""
DOWNLOAD=0
DL_SECONDS=10
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGETS_FILE="$DIR/targets.txt"
NEAR="东京 大阪 首尔 新加坡 洛杉矶 硅谷 西雅图"

usage() { sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

while getopts "c:t:f:a:qdmh" opt; do
  case "$opt" in
    c) COUNT="$OPTARG" ;;
    t) TIMEOUT="$OPTARG" ;;
    f) TARGETS_FILE="$OPTARG" ;;
    a) AREA="$OPTARG" ;;
    q) QUICK=1 ;;
    d) DOWNLOAD=1 ;;
    m) MARKDOWN=1 ;;
    h) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
done
shift $((OPTIND - 1))

for n in "$COUNT" "$TIMEOUT"; do
  if ! [[ "$n" =~ ^[0-9]+$ ]] || [ "$n" -lt 1 ]; then
    echo "参数错误：-c 和 -t 后面要跟正整数" >&2; exit 1
  fi
done
command -v ping >/dev/null 2>&1 || { echo "找不到 ping 命令" >&2; exit 1; }

# 每行：地区|机房|地址|测试文件
NODES=()
if [ "$#" -gt 0 ]; then
  for ip in "$@"; do NODES+=("自定义|$ip|$ip|-"); done
elif [ -r "$TARGETS_FILE" ]; then
  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    IFS='|' read -r area city _ _ <<<"$line"
    if [ "$QUICK" -eq 1 ] && [[ " $NEAR " != *" $city "* ]]; then continue; fi
    if [ -n "$AREA" ] && [ "$area" != "$AREA" ]; then continue; fi
    NODES+=("$line")
  done <"$TARGETS_FILE"
else
  echo "找不到测速地址文件：$TARGETS_FILE（也可以直接在命令后面写 IP）" >&2; exit 1
fi
[ "${#NODES[@]}" -gt 0 ] || { echo "没有要测的机房，检查 -a 后面的地区名" >&2; exit 1; }

run_ping() {
  if [ "$(uname -s)" = "Darwin" ]; then
    ping -c "$COUNT" -W "$((TIMEOUT * 1000))" "$1" 2>&1
  else
    ping -c "$COUNT" -W "$TIMEOUT" "$1" 2>&1
  fi
}

level() {
  awk -v v="$1" -v l="${2:-0}" 'BEGIN { if (l > 20) print "丢包多"; else if (v < 80) print "很好"; else if (v < 160) print "不错"; else if (v < 260) print "一般"; else print "偏慢" }'
}

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

echo "Vultr 机房延迟测试：共 ${#NODES[@]} 个，每个 ping $COUNT 次"
echo
i=1
for node in "${NODES[@]}"; do
  IFS='|' read -r area city host file <<<"$node"
  out="$(run_ping "$host")"
  avg="$(printf '%s\n' "$out" | awk -F'/' '/min\/avg\/max/ || /round-trip/ { if (NF >= 5) { print $5; exit } }')"
  loss="$(printf '%s\n' "$out" | grep -o '[0-9.]*% packet loss' | grep -o '^[0-9.]*' | awk '{ printf "%.0f", $1 }')"
  if [ -n "$avg" ]; then
    printf '[%2d/%2d] %9s ms  丢包 %4s%%  %s\n' "$i" "${#NODES[@]}" "$avg" "${loss:-0}" "$city"
    printf '%s\t%s\t%s\t%s\t%s ms\t%s%%\t%s\t%s\n' "$avg" "$city" "$area" "$host" "$avg" "${loss:-0}" "$(level "$avg" "${loss:-0}")" "$file" >>"$tmp"
  else
    printf '[%2d/%2d]      不通                 %s\n' "$i" "${#NODES[@]}" "$city"
    printf '999999\t%s\t%s\t%s\t-\t100%%\t不通\t%s\n' "$city" "$area" "$host" "$file" >>"$tmp"
  fi
  i=$((i + 1))
done

echo
echo "按延迟从低到高："
if [ "$MARKDOWN" -eq 1 ]; then
  echo "| 机房 | 地区 | 平均延迟 | 丢包 | 评价 |"
  echo "|---|---|---:|---:|---|"
  sort -n "$tmp" | while IFS=$'\t' read -r _ city area host avg loss lv file; do
    echo "| $city | $area | $avg | $loss | $lv |"
  done
else
  sort -n "$tmp" | while IFS=$'\t' read -r _ city area host avg loss lv file; do
    printf '%12s  丢包 %5s  %s  %s（%s）\n' "$avg" "$loss" "$lv" "$city" "$area"
  done
fi

if [ "$DOWNLOAD" -eq 1 ]; then
  command -v curl >/dev/null 2>&1 || { echo "测下载速度需要 curl" >&2; exit 1; }
  echo
  echo "下载速度（延迟最低的 3 个机房，各下载 ${DL_SECONDS} 秒）："
  sort -n "$tmp" | awk -F'\t' '$1 < 999999' | head -3 | while IFS=$'\t' read -r _ city area host avg loss lv file; do
    [ "$file" = "-" ] && { echo "  $city：自定义 IP 没有测试文件，跳过"; continue; }
    url="https://$host/vultr.com.100MB.bin"
    speed="$(curl -s -o /dev/null --max-time "$DL_SECONDS" -w '%{speed_download}' "$url" 2>/dev/null)"
    awk -v s="${speed:-0}" -v c="$city" 'BEGIN { printf "  %-8s %8.1f Mbps（%.1f MB/s）\n", c, s*8/1000000, s/1000000 }'
  done
fi
echo
echo "怎么看：延迟低于 80 ms 很好，80～160 ms 不错，160～260 ms 一般；丢包比延迟更要紧，丢包超过 20% 标“丢包多”。晚上 8 点到 11 点再测一次更接近实际体验。显示“不通”多半是沿途不回应 ping，在浏览器打开 https://测速域名/vultr.com.100MB.bin，能下载就是通的。"
