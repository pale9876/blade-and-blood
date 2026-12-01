export const game = {
  title: "유영",
  latin: "YUYEONG",
  subtitle: "빛이 잠긴 바다",
  tagline: "빛이 잠긴 바다에서,\n이름을 잃은 별을 건진다.",
  genre: "Atmospheric Action Adventure",
  genreKo: "대기형 액션 어드벤처",
  studio: "물빛 스튜디오",
  studioLatin: "MULBIT STUDIO",
  release: "2027. 03. 19",
  platforms: "PC · PS5 · XBOX SERIES X|S",
  mode: "싱글 플레이",
  description:
    "별이 바다로 떨어진 뒤, 하늘은 오래도록 비어 있었다. 이름을 잃은 잠수부 유영은 마지막 등불을 들고 물속에 잠긴 도시 하늘우물로 내려간다. 빛을 건질 때마다 돌아오는 기억, 그리고 그 빛을 차지하려는 자들. 아주 깊은 곳에서, 잊힌 하늘의 진실이 기다린다.",
};

export const stats = [
  { value: "1,200", unit: "m", label: "가장 깊은 수심" },
  { value: "7", unit: "곳", label: "이어지는 심연" },
  { value: "1,024", unit: "개", label: "가라앉은 별" },
  { value: "1", unit: "개", label: "남은 등불" },
];

export const chapters = [
  {
    no: "01",
    kicker: "THE NIGHT THE STARS FELL",
    title: "별이 떨어진 밤",
    body: "어느 겨울, 하늘의 별 1,024개가 동시에 꺼졌다. 별들은 불꽃도 소리도 없이 바다로 가라앉았고, 다음 날 아침 해안선은 삼백 미터나 물러나 있었다. 사람들은 그것을 재난이라 불렀지만, 등불회는 다른 이름으로 불렀다. 하늘이 잠들었다고.",
    quote: "하늘은 죽지 않았다. 다만, 아주 깊이 가라앉았을 뿐.",
  },
  {
    no: "02",
    kicker: "THE DROWNED CITY",
    title: "하늘우물",
    body: "도시의 한가운데에는 하늘 전체를 비추던 우물이 있었다. 별이 떨어진 뒤, 그 우물은 수직의 바다가 되었다. 일곱 층으로 이어진 물길은 각기 다른 빛과 생명을 품고, 바닥에는 아무도 돌아오지 못한 심연이 있다. 하늘우물은 무덤이 아니라, 아직 끝나지 않은 하늘이다.",
    quote: "물은 기억을 지우지 않는다. 다만, 아주 천천히 읽을 뿐.",
  },
  {
    no: "03",
    kicker: "THE LANTERN ORDER",
    title: "빛을 지키는 사람들",
    body: "등불회는 별의 파편을 등불에 담아 기억을 보존하는 사람들이다. 그들은 빛을 소유하지 않는다. 다만, 잊히지 않도록 붙들고 있을 뿐. 일곱 번째 등대의 마지막 등지기인 유영은, 자신의 이름조차 등불 속에 두고 왔다. 이름을 되찾는 일은, 아마 가장 깊은 곳에서 시작될 것이다.",
    quote: "빛은 기억을 먹고 자란다. 그러니 조심해. 무엇을 밝히고 있는지.",
  },
];

export type Character = {
  id: string;
  name: string;
  latin: string;
  role: string;
  affiliation: string;
  age: string;
  image: string;
  quote: string;
  description: string;
  note: string;
  accent: string;
};

export const characters: Character[] = [
  {
    id: "yuyeong",
    name: "유영",
    latin: "YUYEONG",
    role: "이름을 잃은 잠수부",
    affiliation: "등불회 · 제7등대",
    age: "24세",
    image: "/images/yuyeong.webp",
    quote: "내 이름을 찾거든, 꼭 돌려줘. 그때까지는 이 등불로 널 기억할게.",
    description:
      "별이 떨어진 밤, 바다로 뛰어든 유일한 생존자. 빛을 등불에 담는 재주는 타고났지만 정작 자신의 과거는 비어 있다. 남은 것은 작은 등불 하나, 그리고 아직 건지지 못한 이름 하나뿐이다.",
    note: "등불에 담긴 기억은 열두 개. 그중 자신의 이름은 아직 없다.",
    accent: "#B08A57",
  },
  {
    id: "mumyeong",
    name: "무명",
    latin: "MUMYEONG",
    role: "이름 없는 안내자",
    affiliation: "심연의 뱃사공",
    age: "나이 미상",
    image: "/images/mumyeong.webp",
    quote: "이름을 잊은 자만이 바닥까지 갈 수 있어. 축복인지 저주인지는, 끝에서 알게 될 거야.",
    description:
      "하늘우물의 물길을 잇는 존재. 얼굴 대신 백자 가면을 쓰고, 작은 등불 떼와 함께 다닌다. 유영이 잃어버린 것들을 알고 있는 듯하지만, 결코 먼저 말해주지 않는다. 그들은 이름을 묻지 말라고 한다.",
    note: "가면 아래에 얼굴이 있는지는 아무도 확인하지 못했다.",
    accent: "#7C9C9C",
  },
  {
    id: "gael",
    name: "가엘",
    latin: "GAEL",
    role: "별을 삼키는 자",
    affiliation: "별사냥꾼의 우두머리",
    age: "38세",
    image: "/images/gael.webp",
    quote: "별 하나에 사람 하나가 들어 있어. 그걸 하늘에 돌려주는 건, 너무 낭비잖아.",
    description:
      "무너진 하늘을 대신할 인공의 밤을 설계하는 남자. 빛나는 새장을 들고 다니며, 회수된 별들을 그 안에 가둔다. 우아한 목소리와 확신에 찬 잔인함. 그는 자신이 구원자라고 믿는다.",
    note: "그의 새장에는 이미 1,021개의 별이 갇혀 있다.",
    accent: "#9C7A46",
  },
];

export type Feature = {
  id: string;
  no: string;
  title: string;
  latin: string;
  summary: string;
  body: string;
  tags: string[];
  plate: "thread" | "lantern" | "current";
};

export const features: Feature[] = [
  {
    id: "thread",
    no: "01",
    title: "빛의 실",
    latin: "THE LIGHT THREAD",
    summary: "끊어지지 않는 단 하나의 길",
    body: "등불에서 뻗어 나온 실은 폐허의 고리에 걸리고, 조류를 가르고, 어둠 속의 길을 그린다. 실을 당겨 빠르게 이동하거나, 적의 움직임을 묶을 수 있다. 중요한 것은 실을 끊지 않는 것. 그리고, 어디에 걸 것인지 아는 것.",
    tags: ["이동", "전투", "길찾기"],
    plate: "thread",
  },
  {
    id: "lantern",
    no: "02",
    title: "기억의 등불",
    latin: "THE MEMORY LANTERN",
    summary: "빛은 기억을 먹고 자란다",
    body: "가라앉은 별의 파편에는 누군가의 기억이 들어 있다. 기억을 회수할수록 등불은 새로운 색과 힘을 얻는다. 그러나 모든 기억을 담을 수는 없다. 무엇을 남기고 무엇을 흘려보낼지가, 유영이 어떤 사람이었는지를 결정한다.",
    tags: ["성장", "서사", "선택"],
    plate: "lantern",
  },
  {
    id: "drift",
    no: "03",
    title: "심연 유영",
    latin: "ABYSSAL DRIFT",
    summary: "물은 적이 아니라, 문이다",
    body: "스태미나 바는 없다. 대신 물의 밀도와 흐름이 유영의 속도와 방향을 바꾼다. 수직으로 열린 하늘우물을 자유롭게 오가며, 압력의 주머니와 살아 있는 산호초 사이를 미끄러진다. 아래로 내려가는 일은, 결코 떨어지는 일이 아니다.",
    tags: ["탐험", "유체 이동", "수직성"],
    plate: "current",
  },
];

export const gallery = [
  {
    id: "archive",
    src: "/images/ruins.webp",
    title: "가라앉은 서고",
    latin: "THE DROWNED ARCHIVE",
    caption: "하늘우물 제3층. 기록이 물이 된 곳.",
    alt: "물속에 잠긴 도서관과 떠다니는 빛나는 책들, 아치형 창으로 스며드는 은은한 빛",
  },
  {
    id: "whale",
    src: "/images/whale.webp",
    title: "빛의 고래",
    latin: "THE LUMINOUS WHALE",
    caption: "별을 품은 수호 생물. 등대보다 크고, 아주 느리다.",
    alt: "백색 폐허 사이를 유영하는 거대하고 반투명한 고래 형태의 빛 생명체와 작은 잠수부",
  },
  {
    id: "lighthouse",
    src: "/images/lighthouse.webp",
    title: "마지막 등대",
    latin: "THE LAST LANTERN",
    caption: "물속에서도 꺼지지 않는 유일한 불.",
    alt: "물에 잠긴 등대 내부의 나선형 계단과 꼭대기에서 빛나는 호박색 등불",
  },
];

export const heroImage =
  "/images/hero.webp";
export const worldImage =
  "/images/world.webp";
