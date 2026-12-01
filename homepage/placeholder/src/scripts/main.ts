const prefersReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

/* ------------------------------------------------------------------
   Header, scroll progress, active section
   ------------------------------------------------------------------ */

const header = document.querySelector<HTMLElement>("[data-header]");
const scrollFill = document.querySelector<HTMLElement>("[data-scroll-fill]");
const scrollBead = document.querySelector<HTMLElement>("[data-scroll-bead]");
const headerProgress = document.querySelector<HTMLElement>("[data-header-progress]");
const hero = document.querySelector<HTMLElement>(".hero");
const heroImage = document.querySelector<HTMLElement>(".hero__media img");
const navLinks = Array.from(document.querySelectorAll<HTMLElement>("[data-nav]"));
const threadDots = Array.from(document.querySelectorAll<HTMLElement>("[data-thread-dot]"));
const trackedSections = ["world", "characters", "features", "gallery", "signup"]
  .map((id) => document.getElementById(id))
  .filter((section): section is HTMLElement => section !== null);

let ticking = false;

function updateScrollUI() {
  const scrollY = window.scrollY;
  const viewport = window.innerHeight;
  const max = document.documentElement.scrollHeight - viewport;
  const progress = max > 0 ? Math.min(1, Math.max(0, scrollY / max)) : 0;

  header?.classList.toggle("is-scrolled", scrollY > 24);

  if (scrollFill) scrollFill.style.transform = `scaleY(${progress})`;
  if (scrollBead) scrollBead.style.top = `${progress * 100}%`;
  if (headerProgress) headerProgress.style.transform = `scaleX(${progress})`;

  if (hero && heroImage && !prefersReducedMotion && scrollY < viewport * 1.2) {
    hero.style.setProperty("--hero-y", `${scrollY * 0.16}px`);
  }

  const probe = viewport * 0.42;
  let activeId = "";
  for (const section of trackedSections) {
    const rect = section.getBoundingClientRect();
    if (rect.top <= probe && rect.bottom > probe) {
      activeId = section.id;
      break;
    }
  }

  navLinks.forEach((link) => {
    link.classList.toggle("is-active", link.dataset.nav === activeId);
  });
  threadDots.forEach((dot) => {
    dot.classList.toggle("is-active", dot.dataset.threadDot === activeId);
  });

  ticking = false;
}

function requestScrollUpdate() {
  if (!ticking) {
    ticking = true;
    window.requestAnimationFrame(updateScrollUI);
  }
}

window.addEventListener("scroll", requestScrollUpdate, { passive: true });
window.addEventListener("resize", requestScrollUpdate);
updateScrollUI();

/* ------------------------------------------------------------------
   Reveal on scroll
   ------------------------------------------------------------------ */

const revealElements = Array.from(document.querySelectorAll<HTMLElement>("[data-reveal]"));

if (prefersReducedMotion || !("IntersectionObserver" in window)) {
  revealElements.forEach((element) => element.classList.add("is-visible"));
} else {
  const revealObserver = new IntersectionObserver(
    (entries, observer) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-visible");
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12, rootMargin: "0px 0px -6% 0px" },
  );

  revealElements.forEach((element) => revealObserver.observe(element));
}

/* ------------------------------------------------------------------
   Mobile menu
   ------------------------------------------------------------------ */

const menuToggle = document.querySelector<HTMLButtonElement>("[data-menu-toggle]");
const mobileMenu = document.querySelector<HTMLElement>("[data-menu]");
const mobileMenuLabel = menuToggle?.querySelector<HTMLElement>(".sr-only");
const pageMain = document.querySelector<HTMLElement>("main");
const pageFooter = document.querySelector<HTMLElement>("footer");
const skipLink = document.querySelector<HTMLElement>(".skip-link");

function setMenu(open: boolean, restoreFocus = true) {
  if (!menuToggle || !mobileMenu) return;

  menuToggle.setAttribute("aria-expanded", String(open));
  mobileMenu.classList.toggle("is-open", open);
  mobileMenu.setAttribute("aria-hidden", String(!open));
  mobileMenu.inert = !open;
  if (pageMain) pageMain.inert = open;
  if (pageFooter) pageFooter.inert = open;
  if (skipLink) skipLink.inert = open;
  header?.classList.toggle("is-menu-open", open);
  document.body.classList.toggle("is-locked", open);
  if (mobileMenuLabel) mobileMenuLabel.textContent = open ? "메뉴 닫기" : "메뉴 열기";

  if (open) {
    const firstLink = mobileMenu.querySelector<HTMLAnchorElement>("a");
    window.setTimeout(() => firstLink?.focus(), 120);
  } else if (restoreFocus) {
    menuToggle.focus();
  }
}

menuToggle?.addEventListener("click", () => {
  setMenu(menuToggle.getAttribute("aria-expanded") !== "true");
});

mobileMenu?.querySelectorAll<HTMLAnchorElement>("[data-menu-link]").forEach((link) => {
  link.addEventListener("click", () => {
    const targetId = link.getAttribute("href")?.replace(/^#/, "");
    setMenu(false, false);
    if (!targetId) return;
    const target = document.getElementById(targetId);
    if (!target) return;
    target.setAttribute("tabindex", "-1");
    window.setTimeout(() => target.focus({ preventScroll: true }), 0);
  });
});

header?.querySelectorAll<HTMLAnchorElement>("a").forEach((link) => {
  link.addEventListener("click", () => {
    if (mobileMenu?.classList.contains("is-open")) setMenu(false, false);
  });
});

document.addEventListener("keydown", (event) => {
  const menuOpen = mobileMenu?.classList.contains("is-open") ?? false;

  if (event.key === "Escape" && menuOpen) {
    setMenu(false);
    return;
  }

  if (event.key !== "Tab" || !menuOpen || !menuToggle || !mobileMenu) return;

  const focusables: HTMLElement[] = [
    menuToggle,
    ...mobileMenu.querySelectorAll<HTMLElement>("a[href]"),
  ];
  const first = focusables[0];
  const last = focusables[focusables.length - 1];
  if (!first || !last) return;

  if (event.shiftKey && document.activeElement === first) {
    event.preventDefault();
    last.focus();
  } else if (!event.shiftKey && document.activeElement === last) {
    event.preventDefault();
    first.focus();
  }
});

window.addEventListener("resize", () => {
  if (window.innerWidth > 980 && mobileMenu?.classList.contains("is-open")) {
    setMenu(false);
  }
});

/* ------------------------------------------------------------------
   Hero pointer glow + particles
   ------------------------------------------------------------------ */

const heroPointer = document.querySelector<HTMLElement>("[data-hero-pointer]");

if (hero && heroPointer && window.matchMedia("(pointer: fine)").matches) {
  hero.addEventListener("pointermove", (event) => {
    const rect = hero.getBoundingClientRect();
    heroPointer.style.left = `${event.clientX - rect.left}px`;
    heroPointer.style.top = `${event.clientY - rect.top}px`;
    hero.classList.add("is-pointer-active");
  });

  hero.addEventListener("pointerleave", () => {
    hero.classList.remove("is-pointer-active");
  });
}

const particleCanvas = document.querySelector<HTMLCanvasElement>("[data-particles]");

if (particleCanvas && !prefersReducedMotion) {
  const context = particleCanvas.getContext("2d");

  if (context) {
    type Particle = {
      x: number;
      y: number;
      radius: number;
      speed: number;
      drift: number;
      alpha: number;
      phase: number;
      warm: boolean;
    };

    let particles: Particle[] = [];
    let width = 0;
    let height = 0;
    let animationFrame = 0;

    const createParticles = () => {
      const count = Math.min(56, Math.round((width * height) / 26000));
      particles = Array.from({ length: count }, () => ({
        x: Math.random() * width,
        y: Math.random() * height,
        radius: Math.random() * 2.2 + 0.5,
        speed: Math.random() * 0.22 + 0.06,
        drift: Math.random() * 0.4 - 0.2,
        alpha: Math.random() * 0.4 + 0.12,
        phase: Math.random() * Math.PI * 2,
        warm: Math.random() > 0.72,
      }));
    };

    const resizeCanvas = () => {
      const rect = particleCanvas.getBoundingClientRect();
      const ratio = Math.min(window.devicePixelRatio || 1, 2);
      width = rect.width;
      height = rect.height;
      particleCanvas.width = Math.round(width * ratio);
      particleCanvas.height = Math.round(height * ratio);
      context.setTransform(ratio, 0, 0, ratio, 0, 0);
      createParticles();
    };

    let start = performance.now();

    const draw = (now: number) => {
      const elapsed = now - start;
      context.clearRect(0, 0, width, height);

      for (const particle of particles) {
        particle.y -= particle.speed;
        particle.x += Math.sin(elapsed * 0.0004 + particle.phase) * 0.12 + particle.drift * 0.04;

        if (particle.y < -10) {
          particle.y = height + 10;
          particle.x = Math.random() * width;
        }
        if (particle.x < -10) particle.x = width + 10;
        if (particle.x > width + 10) particle.x = -10;

        context.beginPath();
        context.arc(particle.x, particle.y, particle.radius, 0, Math.PI * 2);
        context.fillStyle = particle.warm
          ? `rgba(216, 189, 143, ${particle.alpha})`
          : `rgba(255, 255, 255, ${particle.alpha})`;
        context.shadowBlur = particle.radius > 1.4 ? 8 : 0;
        context.shadowColor = particle.warm ? "rgba(216, 189, 143, 0.6)" : "rgba(255, 255, 255, 0.7)";
        context.fill();
      }
      context.shadowBlur = 0;

      animationFrame = window.requestAnimationFrame(draw);
    };

    const startAnimation = () => {
      window.cancelAnimationFrame(animationFrame);
      start = performance.now();
      animationFrame = window.requestAnimationFrame(draw);
    };

    resizeCanvas();
    startAnimation();

    window.addEventListener("resize", resizeCanvas);

    document.addEventListener("visibilitychange", () => {
      if (document.hidden) {
        window.cancelAnimationFrame(animationFrame);
      } else {
        startAnimation();
      }
    });
  }
}

/* ------------------------------------------------------------------
   Character tabs
   ------------------------------------------------------------------ */

const characterTabs = Array.from(document.querySelectorAll<HTMLButtonElement>("[data-char-tab]"));
const characterPortraits = Array.from(document.querySelectorAll<HTMLElement>("[data-portrait]"));
const characterQuotes = Array.from(document.querySelectorAll<HTMLElement>("[data-char-quote]"));
const characterPanels = Array.from(document.querySelectorAll<HTMLElement>("[data-char-panel]"));
const characterGhost = document.querySelector<HTMLElement>("[data-char-ghost]");
const characterIndex = document.querySelector<HTMLElement>("[data-char-index]");
const characterVertical = document.querySelector<HTMLElement>(".chars__vertical");

function activateCharacter(id: string, focusTab = false) {
  const index = characterTabs.findIndex((tab) => tab.dataset.charTab === id);
  if (index === -1) return;

  characterTabs.forEach((tab, tabIndex) => {
    const active = tabIndex === index;
    tab.setAttribute("aria-selected", String(active));
    tab.tabIndex = active ? 0 : -1;
    if (active && focusTab) tab.focus();
  });

  characterPortraits.forEach((portrait) => {
    const active = portrait.dataset.portrait === id;
    portrait.classList.toggle("is-active", active);
    portrait.setAttribute("aria-hidden", String(!active));
  });

  characterQuotes.forEach((quote) => {
    const active = quote.dataset.charQuote === id;
    quote.classList.toggle("is-active", active);
    quote.setAttribute("aria-hidden", String(!active));
  });

  characterPanels.forEach((panel) => {
    panel.hidden = panel.dataset.charPanel !== id;
  });

  if (characterGhost) characterGhost.textContent = String(index + 1).padStart(2, "0");
  if (characterIndex) characterIndex.textContent = `0${index + 1} / 0${characterTabs.length}`;

  if (characterVertical) {
    const name = characterTabs[index]?.querySelector(".chars__tab-latin")?.textContent ?? "";
    characterVertical.textContent = `Character Plates — ${name}`;
  }
}

characterTabs.forEach((tab, index) => {
  tab.addEventListener("click", () => activateCharacter(tab.dataset.charTab ?? ""));

  tab.addEventListener("keydown", (event) => {
    const lastIndex = characterTabs.length - 1;
    let nextIndex = index;

    if (event.key === "ArrowRight" || event.key === "ArrowDown") nextIndex = index === lastIndex ? 0 : index + 1;
    else if (event.key === "ArrowLeft" || event.key === "ArrowUp") nextIndex = index === 0 ? lastIndex : index - 1;
    else if (event.key === "Home") nextIndex = 0;
    else if (event.key === "End") nextIndex = lastIndex;
    else return;

    event.preventDefault();
    activateCharacter(characterTabs[nextIndex].dataset.charTab ?? "", true);
  });
});

/* ------------------------------------------------------------------
   Gallery rail
   ------------------------------------------------------------------ */

const galleryRail = document.querySelector<HTMLElement>("[data-gallery-rail]");
const galleryPrev = document.querySelector<HTMLButtonElement>("[data-gallery-prev]");
const galleryNext = document.querySelector<HTMLButtonElement>("[data-gallery-next]");
const galleryProgress = document.querySelector<HTMLElement>("[data-gallery-progress]");

function galleryStep() {
  if (!galleryRail) return 0;
  const first = galleryRail.querySelector<HTMLElement>(".gallery__item");
  if (!first) return galleryRail.clientWidth * 0.8;
  const gap = parseFloat(getComputedStyle(galleryRail).columnGap || "24") || 24;
  return first.getBoundingClientRect().width + gap;
}

function updateGalleryProgress() {
  if (!galleryRail || !galleryProgress) return;
  const max = galleryRail.scrollWidth - galleryRail.clientWidth;
  const ratio = max > 0 ? galleryRail.scrollLeft / max : 0;
  galleryProgress.style.width = `${Math.max(14, ratio * 100)}%`;
}

galleryPrev?.addEventListener("click", () => {
  galleryRail?.scrollBy({ left: -galleryStep(), behavior: prefersReducedMotion ? "auto" : "smooth" });
});

galleryNext?.addEventListener("click", () => {
  galleryRail?.scrollBy({ left: galleryStep(), behavior: prefersReducedMotion ? "auto" : "smooth" });
});

galleryRail?.addEventListener("scroll", updateGalleryProgress, { passive: true });
window.addEventListener("resize", updateGalleryProgress);
updateGalleryProgress();

/* ------------------------------------------------------------------
   Lightbox
   ------------------------------------------------------------------ */

const lightbox = document.querySelector<HTMLDialogElement>("[data-lightbox]");
const lightboxImage = document.querySelector<HTMLImageElement>("[data-lightbox-img]");
const lightboxTitle = document.querySelector<HTMLElement>("[data-lightbox-title]");
const lightboxKicker = document.querySelector<HTMLElement>("[data-lightbox-kicker]");
const lightboxCaption = document.querySelector<HTMLElement>("[data-lightbox-caption]");
const lightboxIndex = document.querySelector<HTMLElement>("[data-lightbox-index]");
const lightboxClose = document.querySelector<HTMLButtonElement>("[data-lightbox-close]");
const lightboxPrev = document.querySelector<HTMLButtonElement>("[data-lightbox-prev]");
const lightboxNext = document.querySelector<HTMLButtonElement>("[data-lightbox-next]");
const galleryItems = Array.from(document.querySelectorAll<HTMLButtonElement>("[data-gallery-item]"));

let currentGalleryIndex = 0;

function renderLightbox() {
  const item = galleryItems[currentGalleryIndex];
  if (!item) return;

  if (lightboxImage) {
    lightboxImage.src = item.dataset.src ?? "";
    lightboxImage.alt = item.dataset.alt ?? "";
  }
  if (lightboxTitle) lightboxTitle.textContent = item.dataset.title ?? "";
  if (lightboxKicker) lightboxKicker.textContent = `FIG. 0${currentGalleryIndex + 1} — ${item.dataset.latin ?? ""}`;
  if (lightboxCaption) lightboxCaption.textContent = item.dataset.caption ?? "";
  if (lightboxIndex) lightboxIndex.textContent = `0${currentGalleryIndex + 1} / 0${galleryItems.length}`;
}

function openLightbox(index: number) {
  if (!lightbox) return;
  currentGalleryIndex = index;
  renderLightbox();
  lightbox.showModal();
  document.body.classList.add("is-locked");
  lightboxClose?.focus();
}

function stepLightbox(direction: number) {
  if (!galleryItems.length) return;
  currentGalleryIndex = (currentGalleryIndex + direction + galleryItems.length) % galleryItems.length;
  renderLightbox();
}

galleryItems.forEach((item, index) => {
  item.addEventListener("click", () => openLightbox(index));
});

lightboxClose?.addEventListener("click", () => lightbox?.close());
lightboxPrev?.addEventListener("click", () => stepLightbox(-1));
lightboxNext?.addEventListener("click", () => stepLightbox(1));

lightbox?.addEventListener("close", () => {
  document.body.classList.remove("is-locked");
});

lightbox?.addEventListener("click", (event) => {
  if (event.target === lightbox) lightbox.close();
});

document.addEventListener("keydown", (event) => {
  if (!lightbox?.open) return;
  if (event.key === "ArrowLeft") {
    event.preventDefault();
    stepLightbox(-1);
  }
  if (event.key === "ArrowRight") {
    event.preventDefault();
    stepLightbox(1);
  }
});

/* ------------------------------------------------------------------
   Pre-registration form
   ------------------------------------------------------------------ */

const signupForm = document.querySelector<HTMLFormElement>("[data-signup-form]");
const signupSuccess = document.querySelector<HTMLElement>("[data-signup-success]");
const successDetail = document.querySelector<HTMLElement>("[data-success-detail]");
const signupReset = document.querySelector<HTMLButtonElement>("[data-signup-reset]");

const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function setFieldError(name: string, message: string) {
  if (!signupForm) return;
  const field = signupForm.querySelector<HTMLElement>(`[data-field="${name}"]`);
  const error = signupForm.querySelector<HTMLElement>(`[data-error-for="${name}"]`);
  field?.classList.toggle("has-error", message.length > 0);
  if (error) error.textContent = message;
  signupForm.querySelectorAll<HTMLInputElement>(`[name="${name}"]`).forEach((input) => {
    input.setAttribute("aria-invalid", String(message.length > 0));
  });
}

function clearFieldError(name: string) {
  setFieldError(name, "");
}

signupForm?.addEventListener("submit", (event) => {
  event.preventDefault();

  const emailInput = signupForm.querySelector<HTMLInputElement>("#email");
  const platformInput = signupForm.querySelector<HTMLInputElement>('input[name="platform"]:checked');
  const consentInput = signupForm.querySelector<HTMLInputElement>('input[name="consent"]');
  const email = emailInput?.value.trim() ?? "";

  let firstInvalid: HTMLElement | null = null;

  if (!email) {
    setFieldError("email", "이메일 주소를 입력해 주세요.");
    firstInvalid = emailInput;
  } else if (!emailPattern.test(email)) {
    setFieldError("email", "올바른 이메일 형식이 아닙니다. 예: name@example.com");
    firstInvalid = emailInput;
  } else {
    clearFieldError("email");
  }

  if (!platformInput) {
    setFieldError("platform", "플랫폼을 선택해 주세요.");
    firstInvalid ??= signupForm.querySelector<HTMLElement>('input[name="platform"]');
  } else {
    clearFieldError("platform");
  }

  if (!consentInput?.checked) {
    setFieldError("consent", "출시 소식 수신에 동의해 주세요.");
    firstInvalid ??= consentInput;
  } else {
    clearFieldError("consent");
  }

  if (firstInvalid) {
    firstInvalid.focus();
    return;
  }

  const entry = {
    email,
    platform: platformInput?.value ?? "",
    createdAt: new Date().toISOString(),
  };

  try {
    const stored = window.localStorage.getItem("yuyeong:preregistrations");
    const list: unknown = stored ? JSON.parse(stored) : [];
    const entries = Array.isArray(list) ? list : [];
    entries.push(entry);
    window.localStorage.setItem("yuyeong:preregistrations", JSON.stringify(entries));
  } catch {
    // Storage can be unavailable in private contexts; the confirmation still works.
  }

  if (signupForm) signupForm.hidden = true;
  if (signupSuccess) {
    signupSuccess.hidden = false;
    if (successDetail) {
      successDetail.textContent = `${email} · ${entry.platform} 플랫폼으로 등록되었습니다.`;
    }
    signupSuccess.focus();
  }
});

signupForm?.querySelector<HTMLInputElement>("#email")?.addEventListener("input", () => clearFieldError("email"));

signupForm?.querySelectorAll<HTMLInputElement>('input[name="platform"]').forEach((input) => {
  input.addEventListener("change", () => clearFieldError("platform"));
});

signupForm?.querySelector<HTMLInputElement>('input[name="consent"]')?.addEventListener("change", () => {
  clearFieldError("consent");
});

signupReset?.addEventListener("click", () => {
  if (!signupForm || !signupSuccess) return;
  signupForm.hidden = false;
  signupSuccess.hidden = true;
  signupForm.reset();
  ["email", "platform", "consent"].forEach(clearFieldError);
  signupForm.querySelector<HTMLInputElement>("#email")?.focus();
});

/* ------------------------------------------------------------------
   Social placeholders
   ------------------------------------------------------------------ */

const toast = document.querySelector<HTMLElement>("[data-toast]");
let toastTimer = 0;

document.querySelectorAll<HTMLElement>(".js-social").forEach((button) => {
  button.addEventListener("click", () => {
    if (!toast) return;
    const name = button.dataset.social ?? "공식";
    toast.textContent = `${name} 공식 채널은 2027년 1월에 공개됩니다.`;
    toast.classList.add("is-visible");
    window.clearTimeout(toastTimer);
    toastTimer = window.setTimeout(() => toast.classList.remove("is-visible"), 3400);
  });
});

(window as Window & { __YUYEONG_READY__?: boolean }).__YUYEONG_READY__ = true;
