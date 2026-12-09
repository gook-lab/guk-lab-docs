"""VTT 자막을 영상당 한 파일의 본문 텍스트로 바꾼다.

사용: python3 vtt2txt.py <vtt 폴더> <출력 폴더>
현재 폴더에 videos.txt · shorts.txt 가 있으면 첫 줄에 제목을 붙인다.
"""
import pathlib
import re
import sys

src = pathlib.Path(sys.argv[1])
out = pathlib.Path(sys.argv[2])
out.mkdir(exist_ok=True)

titles = {}
for name in ("videos.txt", "shorts.txt"):
    path = pathlib.Path(name)
    if not path.exists():
        continue
    for line in path.read_text(encoding="utf-8").splitlines():
        parts = line.split("|")
        titles[parts[0]] = parts[-1]

# yt-dlp 는 <id>.ko.vtt 처럼 저장한다. id 에 점은 없으므로 첫 점까지가 id 다.
ids = sorted({p.name.split(".")[0] for p in src.glob("*.vtt")})
for vid in ids:
    cands = [src / f"{vid}.ko.vtt", src / f"{vid}.ko-orig.vtt"]
    vtt = next((c for c in cands if c.exists()), None)
    if vtt is None:
        continue
    lines = []
    for raw in vtt.read_text(encoding="utf-8").splitlines():
        if "-->" in raw or raw.startswith(("WEBVTT", "Kind:", "Language:")) or not raw.strip():
            continue
        text = re.sub(r"<[^>]+>", "", raw).strip()
        # 자동 자막은 같은 줄을 겹쳐 내보낸다 — 바로 앞과 같으면 건너뛴다
        if text and (not lines or lines[-1] != text):
            lines.append(text)
    (out / f"{vid}.txt").write_text(f"# {titles.get(vid, vid)}\n{' '.join(lines)}\n", encoding="utf-8")
print(len(ids))
