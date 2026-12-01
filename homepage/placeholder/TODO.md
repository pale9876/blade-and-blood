# TODO — 유영(YUYEONG) 게임 소개 사이트

확정된 블루프린트: 가상의 대기형 액션 어드벤처 「유영」의 원페이지 소개 사이트.
확정 스타일: **백야의 유리(Glass Nocturne)** — 본 화이트와 서리 낀 청회색, 반투명 유리 질감, Noto Serif KR, 주 색상 #2C5C6B / 보조 #E9E4D8.

## 1. 시네마틱 히어로
- [x] 화면을 가득 채우는 키아트 위에 대형 한글 타이틀 「유영」, 영문 워드마크, 태그라인을 배치한다.
- [x] 주 CTA(사전예약)와 보조 CTA(세계관 살펴보기), 릴리스 정보(플랫폼·날짜·플레이 모드)를 제공한다.
- [x] 스크롤 유도 표시와 부유하는 빛 입자 연출을 넣되, `prefers-reduced-motion`에서 정지 또는 최소화한다.

검증: `Hero.astro`의 키아트·타이틀·CTA·메타, `main.ts`의 캔버스 입자·포인터 글로우, `global.css`의 모션 감소 규칙을 확인. 빌드 HTML에 `hero-title`, `사전예약 하기`, `세계관 살펴보기`, 플랫폼·출시일·모드가 포함됨.

## 2. 세계관 섹션
- [x] '가라앉은 하늘, 하늘우물'을 주제로 한 장면 이미지와 챕터형 서사 텍스트를 배치한다.
- [x] 별이 떨어진 밤, 하늘우물, 등불회의 세 챕터를 번호와 인용문으로 구분한다.
- [x] 수심 1,200m · 7개의 심연 · 1,024개의 별 등 핵심 키워드 통계를 표시한다.

검증: `World.astro`의 아치형 장면 이미지와 3개 챕터(번호·인용문), 4개 통계 항목. 데스크톱 스티키 이미지는 `max-height: calc(100svh - var(--header-h) - 100px)`로 뷰포트 안에 제한.

## 3. 인물 섹션
- [x] 유영·무명·가엘 세 인물의 대형 초상화를 보여준다.
- [x] 이름을 선택하면 초상화와 프로필(역할·소속·나이·대사·설명)이 전환된다.
- [x] 탭은 키보드 방향키로 이동할 수 있고 `aria-selected` 상태를 반영한다.

검증: `Characters.astro`의 3개 탭·3개 초상화·프로필 패널, `main.ts`의 클릭/ArrowLeft/ArrowRight/ArrowUp/ArrowDown/Home/End 처리와 `aria-selected`·`tabIndex` 동기화. `pnpm check` 0 errors.

## 4. 게임 특징 섹션
- [x] '빛의 실', '기억의 등불', '심연 유영' 세 메커니즘을 비대칭 카드 레이아웃으로 설명한다.
- [x] 각 카드에 번호, 영문 라벨, 설명, 태그, 고유한 선화 도판을 넣는다.

검증: `Features.astro`의 7/5/12 컬럼 비대칭 그리드와 `FeaturePlate.astro`의 3종 SVG 도판. '심연 유영' 카드는 `grid-template-areas: "head head" / "body plate"`로 헤더·본문·도판을 명시 배치. 빌드 CSS에서 해당 규칙 확인.

## 5. 미디어 갤러리
- [x] 수중 폐허·생물·등대 내부 스틸 컷을 가로 스트립으로 탐색한다.
- [x] 이미지를 선택하면 라이트박스에서 확대해 보고, 이전/다음 이동과 ESC 닫기를 지원한다.

검증: `Gallery.astro`의 가로 레일·좌우 컨트롤·진행 막대·네이티브 `<dialog>` 라이트박스, `main.ts`의 열기/닫기·이전/다음·ArrowLeft/ArrowRight·배경 클릭 닫기. 라이트박스 내부 `:focus-visible`은 밝은 종이색 아웃라인으로 대비 확보.

## 6. 사전예약 섹션
- [x] 이메일과 플랫폼(PC/PS5/Xbox)을 입력받고 형식 검증과 오류 메시지를 제공한다.
- [x] 제출 완료 피드백과 개인정보 안내를 표시한다. 정적 사이트이므로 실제 전송 없이 브라우저에만 저장함을 명시한다.

검증: `Signup.astro`의 이메일·플랫폼 라디오·동의 체크박스, `platform-error`/`consent-error` id와 `aria-describedby` 연결, `main.ts`의 빈 값·이메일 형식·플랫폼·동의 검증, `localStorage` 저장, 성공 상태 포커스. 개인정보·콘셉트 데모 고지 포함.

## 7. 내비게이션과 푸터
- [x] '빛의 실' 스크롤 진행 표시와 섹션 이동 메뉴를 제공한다.
- [x] 푸터에 스튜디오 정보, 문의 메일, 소셜 링크, 법적 고지를 넣는다.

검증: `SiteHeader.astro`의 고정 헤더·데스크톱 내비·모바일 전체 화면 메뉴·진행선, `ScrollThread.astro`의 우측 진행 트랙·점·툴팁, `SiteFooter.astro`의 스튜디오·문의·소셜·법적 고지. 스크롤 점은 24×24px 히트 영역으로 확장.

## 8. 반응형 레이아웃과 모션
- [x] 모바일·태블릿·데스크톱에서 레이아웃이 무너지지 않는다.
- [x] 스크롤 등장 애니메이션을 적용하고 모션 감소 설정을 존중한다.
- [x] 키보드 접근성(스킵 링크, 포커스 표시, 모달 포커스)을 보장한다.

검증: 각 컴포넌트의 1180/1080/1020/980/900/760/640px 미디어 쿼리, `global.css`의 `prefers-reduced-motion` 규칙, 스킵 링크·`aria-hidden`·`inert` 기반 모바일 메뉴 포커스 격리, 메뉴 링크 선택 후 대상 섹션 포커스 이동, 라이트박스 포커스 링 대비, 24px 스크롤 점 타깃.

## 9. 검색·공유 메타데이터
- [x] 페이지 타이틀·설명·Open Graph·Twitter 카드·파비콘을 구성한다.
- [x] robots.txt와 사이트맵(플랫폼 생성) 구성을 확인하고 `/manus-routes.json`을 제공한다.

검증: `BaseLayout.astro`의 title/description/OG/Twitter/JSON-LD, `public/favicon.svg`·`favicon.png`·`og.jpg`, `public/robots.txt`, `public/manus-routes.json`(페이지 제목과 동일한 타이틀). 빌드 HTML에서 OG 이미지 CDN URL·Twitter 카드·JSON-LD 확인, `/robots.txt`와 `/manus-routes.json` HTTP 200.

## 최종 검증
- `pnpm check`: 0 errors, 0 warnings, 0 hints (20 files).
- `pnpm build`: 1 page built, `dist/index.html` 64K, CSS 65K.
- 개발 서버: `/`·`/favicon.svg`·`/favicon.png`·`/og.jpg`·`/manus-routes.json`·`/robots.txt` 모두 HTTP 200.
- 원격 이미지 8종이 빌드 HTML에 정확히 참조됨.
