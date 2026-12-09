# 게임 기법 체크리스트 — 조작감 · 판정 · 랜덤 · 연출

> 게임을 새로 시작하거나 「손맛이 없다」는 말이 나왔을 때 훑는 목록입니다.
> 기법마다 **지킬 것 한 줄**과 근거 영상을 붙였습니다.

게임은 수학적으로 공정한 쪽보다 **플레이어가 공정하다고 느끼는 쪽**으로 보정합니다.
아래 기법 대부분이 그 한 문장의 변주입니다. 판정은 플레이어에게 넉넉하게, 랜덤은
고르기 전에, 카메라는 가는 쪽을 먼저 보여 줍니다.

## 출처와 범위 — 저세상개발자 채널 자막 69편

유튜브 채널 [저세상개발자](https://www.youtube.com/@저세상개발자)의 게임 개발 쇼츠 64편과
긴 영상 5편의 자막을 2026-12-09에 받아 읽고 추렸습니다. 채널의 쇼츠는 77편이고,
게임과 무관한 13편(개발자 일상 · AI 소식)은 뺐습니다.

- 자막은 자동 생성본이라 게임 이름이 틀리게 적힌 곳이 있습니다. 이름이 확실한 사례만
  옮겼고, 수치는 영상에서 말한 것만 적었습니다.
- 자막 원문은 저장소에 두지 않습니다. 다시 받을 때는
  [`harness/skills/game-techniques/fetch-transcripts.sh`](../harness/skills/game-techniques/fetch-transcripts.sh)를
  씁니다.
- 이 문서는 영상에서 추린 **출발점**입니다. 프로젝트에서 값을 정해 재 본 결과는 아래
  [적용 기록](#적용-기록--프로젝트에서-잰-값) 절에 덧붙입니다. 잰 적 없는 값을 이 문서에
  규칙처럼 적지 않습니다.

## 조작과 판정 — 플레이어 쪽으로 기운 보정

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 히트박스 비대칭 | 플레이어의 공격 판정은 그림보다 넉넉하게, 플레이어의 피격 판정은 그림보다 작게 | [판정이 관대한 이유](https://www.youtube.com/shorts/hUpx8lUaiDU) |
| 적 공격 예고 | 적의 공격 판정은 동작이 시작되고 일정 시간이 지난 뒤에 켜기 — 보고 피할 틈 | [같은 영상](https://www.youtube.com/shorts/hUpx8lUaiDU) |
| 원거리 탄 축소 | 반응하기 어려운 탄일수록 판정을 작게, 회피 동작 중에는 판정 끄기 | [같은 영상](https://www.youtube.com/shorts/hUpx8lUaiDU) |
| 히트스톱 | 공격이 맞은 순간 화면을 짧게 멈춰 「맞았다」를 전달 | [같은 영상](https://www.youtube.com/shorts/hUpx8lUaiDU) |
| 입력 버퍼 | 조금 일찍 누른 입력을 버리지 않고 다음 가능한 순간에 실행 | [점프 타이밍 보정](https://www.youtube.com/shorts/0gkwRtolL4Y) |
| 코요테 타임 | 조건을 막 벗어난 직후에도 짧은 시간 동안 행동 허용 | [같은 영상](https://www.youtube.com/shorts/0gkwRtolL4Y) |
| 코너 보정 | 모서리에 살짝 걸리면 막지 않고 옆으로 밀어 통과시키기 | [코너 보정](https://www.youtube.com/shorts/hjVLIojpwVk) |
| 가속 · 감속 · 급전환 | 누르면 가속, 떼면 감속하되 반대 입력에는 즉시 방향 전환 — 부드러움과 정밀함을 같이 | [마리오 조작](https://www.youtube.com/shorts/dNsyscOrNMY) |
| 조준 보조 | 겨누기 어려운 시점에서는 가장 가까운 적을 자동으로 잡고, 잡힌 대상을 화면에 표시 | [Z 타게팅](https://www.youtube.com/shorts/OjbUm_hnYFU) |
| 통과 폭 | 문 · 복도 · 계단은 실제 비례보다 넓게 — 충돌 캡슐과 카메라가 같이 지나가야 함 | [문이 큰 이유](https://www.youtube.com/shorts/ncXQqHiFjHQ) |
| 프레임 독립 | 이동량은 프레임에 걸린 시간으로 보정하고, 그릴 때만 가까운 픽셀로 맞추기 | [프레임과 시간](https://www.youtube.com/shorts/Nx4pdJ2lDas) |
| 비물리 점프 | 올라갈 때보다 내려올 때 중력을 크게(마리오는 3배) — 물리보다 조작감 | [점프 공식](https://www.youtube.com/shorts/dluLPk0zjIs) · [마리오 1-1](https://www.youtube.com/watch?v=jhwrqgcReNI) |

억울한 판정 하나가 잘 만든 전투 열 개를 지웁니다. 「피했는데 맞음」보다 「맞췄는데
빗나감」을 사람들이 더 싫어한다는 관찰도 같은 방향입니다
([렉 보정](https://www.youtube.com/shorts/o7waSG4jROw)).

## 카메라 — 지연 추적 · 데드존 · 룩어헤드

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 지연 추적 | 카메라를 캐릭터에 붙이지 않고 매 순간 남은 거리의 일정 비율(영상 예시 10%)만 이동 | [카메라 수학](https://www.youtube.com/shorts/caPi9d2gP7I) |
| 데드존 | 캐릭터 둘레 일정 영역 안에서는 카메라 고정, 벗어날 때만 추적 | [같은 영상](https://www.youtube.com/shorts/caPi9d2gP7I) |
| 룩어헤드 | 카메라를 진행 방향 앞쪽으로 당기기 — 빠르고 장애물이 많을수록 폭을 크게 | [카메라 배치](https://www.youtube.com/shorts/xNp8De8CEoI) |
| 경계 고정 | 더 갈 수 없는 곳에서는 카메라를 멈춰 「여기가 끝」을 전달 | [같은 영상](https://www.youtube.com/shorts/xNp8De8CEoI) |
| 속도감 | 가속 순간 카메라를 뒤로 빼고 살짝 늦게 따라붙기, 잔상 · 가장자리 흐림 | [속도감 연출](https://www.youtube.com/shorts/IQVeIrF3KfE) |

## 전투 설계 — 위험을 지게 만드는 보상

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 전진 전투 | 처치하면 회복, 근접 처치에 추가 보상 — 숨어서 깔짝대는 쪽이 손해가 되게 | [겁쟁이 플레이 막기](https://www.youtube.com/shorts/IZ0zeYEfqjY) |
| 지연 페널티 | 시간을 끌면 강한 적이나 좁아지는 안전 구역으로 압박 | [같은 영상](https://www.youtube.com/shorts/IZ0zeYEfqjY) |
| 리스크 대 리워드 | 안전하고 작은 보상과 위험하고 큰 보상을 **동시에** 제시 | [리스크 대 리워드](https://www.youtube.com/shorts/SauTVeoo6K0) |
| 시야 판정 순서 | 거리로 거르고 → 시야각(내적)으로 거르고 → 남은 대상만 레이캐스트 | [레이캐스팅 시야](https://www.youtube.com/shorts/PRwkpITfW-s) · [내적](https://www.youtube.com/shorts/tfShkMZ49NU) |
| 길찾기 | 소수는 A*, 다수는 구역마다 목적지 방향을 미리 계산한 흐름장 | [길찾기](https://www.youtube.com/shorts/qMGONAZGIqE) |
| 군중 | 가까운 소수만 정밀하게, 먼 다수는 무리 단위로 싸게 | [군중 구현](https://www.youtube.com/shorts/iAn8FPI_Fbo) |
| 원소 상호작용 | 「원소는 물질의 상태를 바꾼다 · 원소끼리 상태를 바꾼다 · 물질끼리는 못 바꾼다」 세 규칙 | [화학 엔진](https://www.youtube.com/shorts/1yxDf1WUIBk) |

## 랜덤 — 고르기 전 무작위 우선

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 입력 무작위성 | 랜덤은 플레이어가 고르기 **전에** 굴리기 — 무작위 선택지를 보여 주고 고르게 하기 | [좋은 랜덤 · 나쁜 랜덤](https://www.youtube.com/shorts/vdbjOLEMQSg) |
| 출력 무작위성 절제 | 고른 **뒤에** 굴리는 랜덤(치명타 · 빗나감)은 줄이고, 쓸 때는 확률을 보여 주기 | [같은 영상](https://www.youtube.com/shorts/vdbjOLEMQSg) |
| 정답 없는 선택지 | 항상 이기는 선택지를 두지 않기 — 빌드용 · 범용이 저마다 쓸모 있게 | [랜덤을 다루는 법](https://www.youtube.com/watch?v=wllDPI7YUmE) |
| 천장 | 꽝이 이어질수록 확률을 올리고 당첨 때 초기화 | [불운 방지](https://www.youtube.com/shorts/eyrRduWl-qo) |
| 셔플백 | 주머니에 종류별로 넣고 다 비워야 다시 채우기 — 특정 결과의 긴 가뭄 방지 | [같은 영상](https://www.youtube.com/shorts/eyrRduWl-qo) |
| 유사 무작위 분포 | 실패할 때마다 확률을 올리되 표기 확률과 기댓값이 맞도록 계수 계산 | [같은 영상](https://www.youtube.com/shorts/eyrRduWl-qo) |
| 체감 확률 보정 | 높은 표기 확률은 실제로 더 잘 맞게 — 사람은 80%를 「거의 확정」으로 읽음 | [랜덤을 다루는 법](https://www.youtube.com/watch?v=wllDPI7YUmE) |
| 시드 | 난수는 시드에서 나오는 수열 — 재현이 필요하면 시드를 저장하고, 조작이 문제면 시드를 숨기기 | [난수 조작](https://www.youtube.com/shorts/djGVMe4imWw) |

랜덤은 선택과 전략의 도구일 때만 재미가 됩니다. 없으면 정답 외우기가 되고, 넘치면
전략 대신 무의미한 재시도를 강요합니다.

## 맵 생성과 레벨 — 수제 조각의 무작위 조합

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 주 경로 보장 | 격자 위에 출구까지 가는 길을 먼저 뽑고, 그 길이 아이템 없이도 통과되게 | [무작위 던전](https://www.youtube.com/shorts/_0qjqwigjLc) |
| 방 템플릿 | 방은 연결 방향별 타입으로 나누고 타입마다 **손으로 만든** 템플릿에서 뽑기 | [같은 영상](https://www.youtube.com/shorts/_0qjqwigjLc) |
| 템플릿 변주 | 정해 둔 자리에 장애물을 무작위로 놓고, 좌우를 뒤집어 가짓수 늘리기 | [같은 영상](https://www.youtube.com/shorts/_0qjqwigjLc) |
| 방 확장식 | 시작 방에서 하나씩 붙여 나가고, 막다른 곳에 보스 · 보물, 이웃이 많은 곳에 비밀방 | [같은 영상](https://www.youtube.com/shorts/_0qjqwigjLc) |
| 구역 분할식 | 지도를 구역으로 나눠 구역마다 방 하나, 통로로 잇기 | [로그의 맵 생성](https://www.youtube.com/shorts/vVVyFUzs-HM) |
| 노이즈 지형 | 높낮이는 순수 랜덤이 아니라 격자 기울기를 보간한 노이즈로, 거칠기가 다른 층을 겹치기 | [펄린 노이즈](https://www.youtube.com/shorts/kY9TYQYxCZM) · [자연 지형](https://www.youtube.com/shorts/3W1tKXhbiEk) |
| 랜드마크 유도 | 주 경로 끝에 멀리서도 보이는 표식 — 샛길에는 보물이나 강한 적 | [맵이 행동을 이끄는 법](https://www.youtube.com/shorts/tQDBuXB6Juo) |
| 갈림길 합류 | 갈라진 길은 다시 하나로 모으기 — 끝없이 갈라지면 관리 불가 | [같은 영상](https://www.youtube.com/shorts/tQDBuXB6Juo) |
| 좁음 뒤 트임 | 좁은 통로 뒤에 넓은 공간을 두어 실제보다 크게 느끼게, 넓이보다 밀도 | [맵이 커 보이는 이유](https://www.youtube.com/shorts/Mo3JFBC_jzk) |

절차적 생성 게임도 구조는 사람이 만듭니다. 밸런스는 수제 조각이, 다양함은 조합이
맡습니다.

## 튜토리얼 · 난이도 · 보상 — 설명 없는 학습

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 설명서 없는 첫 판 | 첫 화면에는 적을 두지 않고, 첫 적은 하나만, 초반 죽음은 손실 없이 바로 재시작 | [마리오 1-1](https://www.youtube.com/watch?v=jhwrqgcReNI) |
| 점증 배치 | 같은 기믹을 쉬운 것 → 어려운 것 순으로, 처음은 실패해도 안전하게 | [같은 영상](https://www.youtube.com/watch?v=jhwrqgcReNI) |
| 행동으로 읽히는 성격 | 다가오는 것은 적, 멀어지는 것은 보상 — 움직임만으로 구분되게 | [같은 영상](https://www.youtube.com/watch?v=jhwrqgcReNI) |
| 동적 난이도 | 연달아 죽으면 장애물을 늦추고 회복 · 중간 지점을 풀기 — 눈치채이면 반감 | [동적 난이도](https://www.youtube.com/shorts/kkhqAHTcu5I) |
| 반복의 보상 | 반복해서 얻은 보상이 그 반복의 효율을 크게 올리게 — 언젠가 끝난다는 믿음 | [노가다를 없애는 보상](https://www.youtube.com/shorts/eHn7TLjzVFU) |
| 반복 강요 금지 | 진행에 반복을 필수로 걸지 않고 취향 · 실력에 따른 선택으로 | [같은 영상](https://www.youtube.com/shorts/eHn7TLjzVFU) |
| 잘게 쪼갠 결산 | 작업을 잘게 나눠 그때그때 보상, 구간 끝에 한눈에 보는 결산 | [같은 영상](https://www.youtube.com/shorts/eHn7TLjzVFU) |

## 그래픽과 연출 — 싸게 그럴듯하게

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 3D → 2D 스프라이트 + 노멀맵 | 3D 모델을 2D 프레임으로 굽고 노멀맵을 같이 구워 빛에 따라 명암이 바뀌게 | [노멀맵](https://www.youtube.com/shorts/i6Mu34lCSb0) |
| 애니메이션과 로직의 프레임 분리 | 그림은 초당 12 · 24장으로 끊어 재생하고 게임은 60프레임으로 — 감성과 반응성 분리 | [고전 애니 느낌](https://www.youtube.com/shorts/EzD5lcxXaik) |
| 멈춰 있어도 움직임 | 정지 상태에도 미세한 움직임 유지 | [같은 영상](https://www.youtube.com/shorts/EzD5lcxXaik) |
| 깊이감 | 먼 층일수록 덜 움직이고 색을 옅게, 캐릭터 앞을 가리는 전경은 어둡게 | [2D 깊이감](https://www.youtube.com/shorts/sXcpPlbJv9c) |
| 공기 | 위에서 드는 빛, 횃불, 안개, 떠다니는 먼지 입자로 밀도감 | [같은 영상](https://www.youtube.com/shorts/sXcpPlbJv9c) |
| 회색조 + 그라디언트 | 배경을 무채색으로 그린 뒤 지역별 색을 그라디언트로 입히기 | [같은 영상](https://www.youtube.com/shorts/sXcpPlbJv9c) |
| 블렌딩 | 빛은 가산(어두운 바탕에서만 선명), 그림자는 곱하기(밝은 바탕에서만 선명) — 대비용 어두운 요소 같이 | [블렌딩](https://www.youtube.com/shorts/Of9pFtvVBJQ) |
| 이징 | 등속 금지 — 시작 · 끝 속도 0(스무드스텝), 튀는 맛은 바운스 · 백, 실무는 베지에 곡선으로 근사 | [애니메이션 수학](https://www.youtube.com/shorts/TomzUe30Ltg) |
| 파괴 연출 | 부서진 모습을 미리 만들어 바꿔치기, 바꾸는 순간은 파편 · 연기로 가리기, 맞은 자국은 데칼 | [파괴 연출](https://www.youtube.com/shorts/QSqcR2sLkdo) |
| 빌보드 | 이펙트는 화면에 평행하게, 지면에 선 물체는 세로축을 고정하고 수평으로만 돌리기 | [빌보드](https://www.youtube.com/shorts/DXsKd52lomQ) · [연기](https://www.youtube.com/shorts/9JsRRFL8G0c) |
| 셀 셰이딩 | 명암을 두세 단계로 줄이고 밝은 색 · 어두운 색을 직접 지정, 외곽선과 테두리 빛 | [카툰 렌더링](https://www.youtube.com/shorts/uub_z3Nc450) |
| 픽셀 아트 규칙 | 겹친 픽셀 · 들쭉날쭉한 기울기 제거, 외곽선은 검정 한 색이 아니라 명암에 맞춰, 디더링 | [픽셀 아트 규칙](https://www.youtube.com/shorts/Ce5YdbY4upM) |
| 구운 그림자 | 움직이지 않는 빛의 그림자는 미리 굽기, 가까운 곳만 고해상도 | [그림자 기법](https://www.youtube.com/shorts/BG70G1Y8Llw) |
| 화면 단위 셰이더 | 색조 · 일렁임 · 안개 · 빛 번짐은 픽셀 셰이더 한 장으로 | [셰이더 최적화](https://www.youtube.com/shorts/3vcl8ZMpZqc) |
| 컬링 · LOD · 인스턴싱 | 안 보이면 그리지 않기, 멀면 단순하게, 같은 것은 한 번에 | [풀 최적화](https://www.youtube.com/shorts/BtBXRm1noIg) |
| 판정 크기 불변 | 꾸밈(신발 · 모자)이 바뀌어도 키와 판정 범위는 그대로 두기 | [하이힐](https://www.youtube.com/shorts/UqMLCjSqwyA) · [모자](https://www.youtube.com/shorts/OU3t2BuWQ9o) |

## 소리와 저장 — 상황 전달과 복구

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 적응형 음악 | 기본 테마 위에 상황마다 악기 층을 더하기, 곡을 바꿀 때는 짧은 전환 소절 | [음악 전환](https://www.youtube.com/shorts/WkvlFYUlvns) |
| 거리 · 가림 | 멀수록 고음을 깎고, 벽에 가리면 먹먹하게, 닫힌 공간은 울리게 | [효과음 물리](https://www.youtube.com/shorts/1q9srGjkpD0) |
| 의미 있는 것만 저장 | 세계 전체가 아니라 사건과 상태만 저장하고 불러올 때 복원 | [저장 방식](https://www.youtube.com/shorts/0fap5_6orlw) |
| 이중 저장 | 저장본 둘을 번갈아 써서 저장 중 꺼져도 직전 것으로 복구 | [같은 영상](https://www.youtube.com/shorts/0fap5_6orlw) |
| 자동 저장 | 수동 저장에 기대지 않기 | [같은 영상](https://www.youtube.com/shorts/0fap5_6orlw) |
| 검산값 | 저장 데이터에 합계를 붙여 손댄 데이터 걸러내기 | [비밀번호 저장](https://www.youtube.com/shorts/ave58m6vuDw) |

## 네트워크 — 멀티플레이를 붙일 때

싱글 게임에는 해당하지 않아 요지만 남깁니다.

| 기법 | 지킬 것 | 출처 |
|---|---|---|
| 서버 권위 + 예측 | 클라이언트는 입력만 보내고 결과는 서버가 계산, 화면은 먼저 예측해 보여 주고 틀리면 보정 | [치트와 지연](https://www.youtube.com/shorts/b-8DpsYLI7Y) |
| 결정적 시뮬레이션 | 같은 입력이면 어느 기기에서나 같은 결과(랜덤 포함) — 입력만 주고받기 | [같은 영상](https://www.youtube.com/shorts/b-8DpsYLI7Y) |
| 롤백 | 입력은 내 화면에 바로 반영하고, 늦게 온 상대 입력은 되감아 빠르게 재생 | [넷코드](https://www.youtube.com/shorts/kap1_O66XCY) |
| 렉 보정 | 맞았는지는 쏜 사람이 본 과거 위치 기준으로 판정 | [렉 보정](https://www.youtube.com/shorts/o7waSG4jROw) |
| 매치메이킹 | 점수 차로 승률을 예측하고, 전적이 적어 불확실한 플레이어일수록 점수를 크게 움직이기 | [매치메이킹](https://www.youtube.com/shorts/uMCwH38GpuY) |

## 사용 시점 — 기획 · 구현 · 손맛 점검

- **기획할 때** — 전투 설계 · 랜덤 · 맵 생성 · 보상 표를 보고, 이번 게임에 넣을 것과
  넣지 않을 것을 계획 문서에 적습니다. 넣지 않는 것도 이유와 함께 적어 두면 나중에
  같은 논의를 반복하지 않습니다.
- **구현할 때** — 조작과 판정 · 카메라 표의 항목을 상수로 꺼내 한 파일에 모읍니다.
  값이 코드 곳곳에 흩어지면 손맛을 조정할 때 찾지 못합니다.
- **「손맛이 없다」는 말이 나왔을 때** — 히트스톱 · 입력 버퍼 · 히트박스 비대칭 · 카메라
  지연 추적 순으로 켜져 있는지 먼저 확인합니다.

에이전트가 이 목록을 단계별로 적용하는 절차는
[`harness/skills/game-techniques/SKILL.md`](../harness/skills/game-techniques/SKILL.md)에 있습니다.

이 문서는 「무엇을 넣을지」까지만 다룹니다. 넣은 뒤의 일은 아래 문서가 맡습니다.

- 값이 맞는지 재기 — [balance-harness](balance-harness.md)(실력별 가상 플레이어 · 합격선)
- 규칙을 화면 없이 돌리기 — [headless-harness](headless-harness.md)
- 에이전트에게 맡길 때의 프롬프트와 화면 문구 — [game-build-prompt](game-build-prompt.md)
- 공개 전 마감 — [game-demo-release](game-demo-release.md)
- 에셋 고르기와 라이선스 — [game-asset-hub](game-asset-hub.md)

## 적용 기록 — 프로젝트에서 잰 값

기법을 실제로 넣고 값을 재면 여기에 한 줄씩 덧붙입니다. 형식은 「프로젝트 · 기법 ·
정한 값 · 확인 방법」입니다.

| 프로젝트 | 기법 | 정한 값 | 확인 방법 |
|---|---|---|---|
| ember-delve(가칭 · 비공개 프로토타입) | 3D → 2D 스프라이트 + 노멀맵 | KayKit GLB를 고각 45° 정사영으로 굽기, 12fps · 8방향, 색 + 노멀 아틀라스 한 쌍 | 구운 노멀이 투영 식과 맞는지 픽셀 대조: 바닥 (128,128,255) · 북벽 앞면 (128,37,218) · 윗면 (128,218,218), 오차 0 (2026-12-09) |
| ember-delve | 적 공격 예고 | 졸개 0.45초 · 마법사 0.75초, 우두머리 내려찍기 0.85초(찍을 자리에 반경 2.7 원) · 돌진 0.7초(달릴 줄 표시, 벽에 박으면 1.5초 멈춤) | 시험: 예고 시간 전에는 맞지 않음 · 원 밖으로 걸어 나가면 맞지 않음 · 옆으로 비키면 벽에 박음. 사람 판정은 아직 없음 (2026-12-09) |
| ember-delve | 이중 저장 · 검산값 | 저장본 둘에 번갈아 쓰고 본문 앞에 검산값을 붙임. 읽을 때 검산이 맞는 것 중 순번이 큰 쪽 | 시험: 왕복이 같음 · 본문이 바뀌거나 쓰다 끊긴 저장본은 버림 · 한쪽만 깨지면 남은 쪽을 읽음 (2026-12-09) |
| ember-delve | 난이도 측정 — 실력 구간 × 판 밖 성장 축([balance-harness](balance-harness.md)) | 마을 강화 4종(체력 · 공격 · 구르기 · 불씨 획득)을 「없음 · 전부」 두 끝으로 | 봇 두 갈래(검 · 시드 12): 피하는 봇은 강화 없이 세 던전 모두 12/12, 걷기만 하는 봇은 첫째 · 둘째 · 셋째 던전 8/12 · 0/12 · 0/12 → 강화 전부면 모두 12/12. 피하는 봇만 봤다면 강화 효과가 보이지 않았음 (2026-12-09) |
