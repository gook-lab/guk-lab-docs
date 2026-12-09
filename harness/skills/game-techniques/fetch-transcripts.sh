#!/usr/bin/env bash
# 저세상개발자 채널의 영상 목록과 한국어 자막을 받아 읽기 좋은 텍스트로 바꾼다.
#
#   사용: ./fetch-transcripts.sh <작업 폴더> [영상ID ...]
#   영상ID 를 주지 않으면 채널의 쇼츠 · 영상 전체를 받는다(영상당 1~2초).
#   결과: <작업 폴더>/videos.txt · shorts.txt(목록), subs/*.vtt(자막), txt/*.txt(본문)
#
# 자막 원문은 저장소에 커밋하지 않는다 — 플레이북에는 요약과 링크만 둔다.

set -euo pipefail
OUT="${1:?작업 폴더를 주세요}"
shift || true
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CHANNEL="https://www.youtube.com/@저세상개발자"

command -v uvx >/dev/null || { echo "uv 가 필요합니다: https://docs.astral.sh/uv/" >&2; exit 1; }
mkdir -p "$OUT/subs"
cd "$OUT"

uvx yt-dlp --flat-playlist --print "%(id)s|%(duration)s|%(view_count)s|%(title)s" "$CHANNEL/videos" > videos.txt
uvx yt-dlp --flat-playlist --print "%(id)s|%(view_count)s|%(title)s" "$CHANNEL/shorts" > shorts.txt

if [ "$#" -gt 0 ]; then
  printf '%s\n' "$@" > ids.txt
else
  cut -d'|' -f1 videos.txt shorts.txt > ids.txt
fi
sed 's#^#https://www.youtube.com/watch?v=#' ids.txt > urls.txt

# 자동 자막(ko)과 원본 자막(ko-orig)을 같이 받는다. 요청 사이 1초 — 한꺼번에 받으면 429 가 난다.
uvx yt-dlp --skip-download --write-subs --write-auto-subs --sub-langs "ko,ko-orig" \
  --sub-format vtt --sleep-requests 1 -o "subs/%(id)s" -a urls.txt

python3 -I "$HERE/vtt2txt.py" subs txt
echo "본문: $OUT/txt ($(ls txt | wc -l | tr -d ' ')편)"
