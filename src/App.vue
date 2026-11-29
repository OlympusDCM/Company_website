<script setup>

import { ref, onMounted, onUnmounted } from 'vue';
import { getInitialTheme, setTheme, applyTheme, watchSystemTheme } from './theme';

const showMenu = ref(false);
function toggleMenu() {
    showMenu.value = !showMenu.value;
}

const theme = ref(getInitialTheme());
const isDark = () => theme.value === 'dark';
function toggleTheme() {
    theme.value = isDark() ? 'light' : 'dark';
    setTheme(theme.value);
}
import About from './sections/about.vue';
import Contact from './sections/contact.vue';
import Products from './sections/products.vue';
import Services from './sections/services.vue';

const sections = [
    { id: 'home', label: 'Home' },
    { id: 'about', label: 'About' },
    { id: 'services', label: 'Services' },
    { id: 'products', label: 'Projects' },
    { id: 'contact', label: 'Contact' }
];
const activeSection = ref('');

const title = 'Olympus DCM';
const titleChars = title.split('');

function scrollToSection(id) {
    const el = document.getElementById(id);
    if (el) {
        el.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
}

function updateActiveSection() {
    let found = '';
    for (const section of sections) {
        const el = document.getElementById(section.id);
        if (el) {
            const rect = el.getBoundingClientRect();
            if (rect.top <= 80 && rect.bottom > 80) {
                found = section.id;
                break;
            }
        }
    }
    activeSection.value = found;
}

let stopSystemThemeWatch = null;

onMounted(() => {
    window.addEventListener('scroll', updateActiveSection);
    updateActiveSection();
    stopSystemThemeWatch = watchSystemTheme((next) => {
        theme.value = next;
        applyTheme(next);
    });
});
onUnmounted(() => {
    window.removeEventListener('scroll', updateActiveSection);
    if (stopSystemThemeWatch) stopSystemThemeWatch();
});

</script>

<template>


        <nav class="navBar">
            <div class="navBar__container">
                <button class="navBar__hamburger" @click="toggleMenu" aria-label="Toggle menu">
                    <span :class="{ open: showMenu }"></span>
                    <span :class="{ open: showMenu }"></span>
                    <span :class="{ open: showMenu }"></span>
                </button>
                            <ul :class="{ open: showMenu }">
                                    <li v-for="section in sections" :key="section.id">
                                            <button
                                                :class="{ selected: activeSection === section.id }"
                                                @click="scrollToSection(section.id); showMenu = false;"
                                            >
                                                {{ section.label }}
                                            </button>
                                    </li>
                            </ul>
                <button
                    class="navBar__theme"
                    type="button"
                    :aria-label="isDark() ? 'Switch to light mode' : 'Switch to dark mode'"
                    :title="isDark() ? 'Light mode' : 'Dark mode'"
                    @click="toggleTheme"
                >
                    <ion-icon :name="isDark() ? 'sunny-outline' : 'moon-outline'"></ion-icon>
                </button>
            </div>
        </nav>


    <div class="firstSection fade-in" id="home">
        <div class="firstSection_content">
            <div class="MainLogo fade-in">
                <img src="/public/resources/VARIANTES/MainLogoBlueNoTitle.png" alt="Logo">
            </div>
            <div class="hero-text">
                <h1 class="hero-title" aria-label="Olympus DCM">
                    <span
                        v-for="(char, i) in titleChars"
                        :key="i"
                        class="hero-title__letter"
                        :style="{ '--letter-delay': `${0.35 + i * 0.07}s` }"
                        aria-hidden="true"
                    >{{ char === ' ' ? '\u00A0' : char }}</span>
                </h1>
                <p class="fade-in hero-sub">IT Consulting services, architecture solutions and tailored software of the best quality, your success is our priority.</p>
            </div>
        </div>
    </div>
    <section id="about" class="fade-in"><About /></section>
    <section id="services" class="fade-in"><Services /></section>
    <section id="products" class="fade-in"><Products /></section>
    <section id="contact" class="fade-in"><Contact /></section>


</template>

<style scoped lang="scss">


.navBar {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    background: var(--nav-bg);
    color: var(--accent);
    border-bottom: 1px solid var(--border-strong);
    z-index: 1000;
    transition: background-color 0.35s ease, border-color 0.35s ease;
    .navBar__container {
        display: flex;
        align-items: center;
        justify-content: center;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 40px;
        height: 60px;
        position: relative;
    }
    .navBar__hamburger {
        display: none;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        width: 40px;
        height: 40px;
        background: none;
        border: none;
        cursor: pointer;
        span {
            display: block;
            width: 28px;
            height: 4px;
            margin: 4px 0;
            background: var(--accent);
            border-radius: 2px;
            transition: 0.3s;
        }
        span.open:nth-child(1) {
            transform: translateY(8px) rotate(45deg);
        }
        span.open:nth-child(2) {
            opacity: 0;
        }
        span.open:nth-child(3) {
            transform: translateY(-8px) rotate(-45deg);
        }
    }
    ul {
        display: flex;
        justify-content: center;
        list-style-type: none;
        padding: 0;
        margin: 0;
        li {
            margin: 0 26px;
            font-family: 'Inter', sans-serif;
            button {
                position: relative;
                background: none;
                border: none;
                color: var(--text-muted);
                font-size: 1rem;
                font-weight: 500;
                cursor: pointer;
                padding: 6px 2px;
                transition: color 0.2s;
                &::after {
                    content: '';
                    position: absolute;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    height: 2px;
                    border-radius: 2px;
                    background: var(--accent);
                    transform: scaleX(0);
                    transition: transform 0.25s ease;
                }
                &:hover {
                    color: var(--accent);
                }
                &.selected {
                    color: var(--accent);
                    font-weight: 700;
                    &::after {
                        transform: scaleX(1);
                    }
                }
            }
        }
    }
    .navBar__theme {
        position: absolute;
        right: 40px;
        top: 50%;
        transform: translateY(-50%);
        display: flex;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        border: 1px solid var(--border);
        border-radius: 50%;
        background: var(--accent-soft);
        color: var(--accent);
        font-size: 1.25rem;
        cursor: pointer;
        transition: background-color 0.3s ease, color 0.3s ease, border-color 0.3s ease, transform 0.3s ease;
        &:hover {
            background: var(--accent);
            color: var(--bg);
            transform: translateY(-50%) rotate(15deg);
        }
    }
    @media (max-width: 900px) {
        .navBar__container {
            height: 56px;
        }
        .navBar__hamburger {
            display: flex;
        }
        ul {
            position: absolute;
            top: 60px;
            left: 0;
            width: 100vw;
            background: var(--nav-bg);
            box-shadow: 0 12px 24px var(--shadow-1);
            border-bottom: 1px solid var(--border);
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            padding: 0;
            margin: 0;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease;
            li {
                margin: 14px 0;
                button {
                    font-size: 1.05rem;
                }
            }
        }
        ul.open {
            max-height: 400px;
            padding-bottom: 20px;
        }
    }
}



.firstSection {
    width: 100%;
    margin: auto;
    padding-bottom: 200px;
    padding-top: 200px;
    font-family: 'Inter', sans-serif;
    .firstSection_content {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 50px;
        width: 100%;
        margin: auto;
        .MainLogo {
            width: 450px;
            height: 450px;
            display: flex;
            align-items: center;
            justify-content: center;
            img {
                width: 100%;
                height: auto;
                display: block;
                margin: 0 auto;
            }
        }
        h1 {
            color: var(--accent);
            font-size: 2.5rem;
            margin-bottom: 10px;
            text-align: center;
        }
        .hero-title {
            letter-spacing: 0.02em;
            perspective: 500px;
        }
        .hero-title__letter {
            display: inline-block;
            color: transparent;
            background: var(--hero-gradient);
            background-size: 250% 100%;
            -webkit-background-clip: text;
            background-clip: text;
            opacity: 0;
            transform: translateY(0.55em) rotateX(-70deg) scale(1.15);
            filter: blur(8px);
            animation:
                letterIn 0.75s cubic-bezier(0.16, 1, 0.3, 1) var(--letter-delay, 0s) forwards,
                letterSheen 5s ease-in-out calc(1.6s + var(--letter-delay, 0s)) infinite;
        }
        p {
            font-size: 1.2rem;
            color: var(--text);
            max-width: 300px;
            text-align: center;
        }
        @media (max-width: 900px) {
            flex-direction: column;
            gap: 20px;
            .MainLogo {
                margin-bottom: 20px;
            }
        }
    }
}


.fade-in {
    opacity: 0;
    transform: translateY(30px);
    animation: fadeInUp 1s ease forwards;
}
.firstSection.fade-in {
    animation-delay: 0.1s;
}
.MainLogo.fade-in {
    animation-delay: 0.2s;
}
section.fade-in {
    animation-delay: 0.5s;
}
.hero-sub.fade-in {
    animation-delay: 1.7s;
}

@keyframes fadeInUp {
    to {
        opacity: 1;
        transform: none;
    }
}

@keyframes letterIn {
    60% {
        opacity: 1;
        filter: blur(1px);
    }
    to {
        opacity: 1;
        transform: none;
        filter: blur(0);
    }
}

@keyframes letterSheen {
    0%,
    100% {
        background-position: 100% 50%;
    }
    50% {
        background-position: 0% 50%;
    }
}

@media (prefers-reduced-motion: reduce) {
    .fade-in,
    .hero-title__letter {
        opacity: 1;
        transform: none;
        filter: none;
        animation: none;
    }
}
</style>