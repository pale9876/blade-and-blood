# PROJECT NOTES — 유영 (YUYEONG)

## Stack & runtime
- Astro 5.18.2 static site, TypeScript, vanilla CSS/TS. Project dir: `/home/ubuntu/yuyeong`
- Dev command declared through Webdev: `pnpm dev` on port 3000 (platform-managed, running).
- Build config: command `pnpm install --frozen-lockfile && pnpm build`, output `dist`.
- Publishing auto_publish: false. Git provider: manus.

## Generated image URLs (Managed Storage, public)
- Hero: `/manus-storage/public/async-images/mJZ1hTEy4IRladwXtq529N/image-1.webp`
- World: `/manus-storage/public/async-images/mJZ1hTEy4IRladwXtq529N/image-2.webp`
- Yuyeong portrait: `/manus-storage/public/async-images/mJZ1hTEy4IRladwXtq529N/image-3.webp`
- Mumyeong portrait: `/manus-storage/public/async-images/mJZ1hTEy4IRladwXtq529N/image-4.webp`
- Gael portrait: `/manus-storage/public/async-images/1TaSWAEHn9hbHC9QnbdmeL/image-1.webp`
- Gallery ruins: `/manus-storage/public/async-images/1TaSWAEHn9hbHC9QnbdmeL/image-2.webp`
- Gallery whale: `/manus-storage/public/async-images/1TaSWAEHn9hbHC9QnbdmeL/image-3.webp`
- Gallery lighthouse: `/manus-storage/public/async-images/1TaSWAEHn9hbHC9QnbdmeL/image-4.webp`

## Public CDN assets
- Logo (app.config.ts logoUrl): `https://files.manuscdn.com/user_upload_by_module/session_file/310519664111867265/WJMYnorCtuonnsDA.png`
- OG image (og:image): `https://files.manuscdn.com/user_upload_by_module/session_file/310519664111867265/pCSjHuSQSQALkmKv.jpg`

## Local design sources
- `tools/og.html` + `tools/og-hero.webp` → 1200x630 OG card; output `public/og.jpg`.
- `public/favicon.svg` → 512x512 `public/favicon.png` rendered with Playwright/Chromium.

## Confirmed blueprint / style
- Game: fictional atmospheric action-adventure 「유영」, tagline "빛이 잠긴 바다에서, 이름을 잃은 별을 건진다."
- Style: 백야의 유리 (Glass Nocturne) — bone white #E9E4D8, frosted blue-grey, sea teal #2C5C6B, Noto Serif KR, translucent glass, asymmetric editorial layout.
- Sections: hero, marquee, prologue, world, characters, features, gallery, signup, footer.
- Features: character tabs with keyboard support; gallery rail + native dialog lightbox; pre-registration form with localStorage-only demo storage and validation; scroll thread + header progress; mobile menu with inert focus isolation; reduced-motion support.

## Remaining before delivery
1. Run `pnpm check` and `pnpm build` after last edits.
2. Optionally run a read-only review agent against TODO.md.
3. Mark TODO items complete with evidence.
4. Commit intended files and push `origin/main` for checkpoint; no auto-publish, so offer publishing.
