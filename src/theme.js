// Lógica del tema claro/oscuro.
// El valor inicial lo aplica un script inline en index.html (sin flash de light);
// aquí sólo leemos/actualizamos el estado.

const STORAGE_KEY = 'olympus-theme';

function systemTheme() {
    return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
}

export function getInitialTheme() {
    const stored = localStorage.getItem(STORAGE_KEY);
    if (stored === 'dark' || stored === 'light') return stored;
    return document.documentElement.dataset.theme || systemTheme();
}

export function applyTheme(theme) {
    document.documentElement.dataset.theme = theme;
}

export function setTheme(theme) {
    applyTheme(theme);
    localStorage.setItem(STORAGE_KEY, theme);
}

// Sigue la preferencia del sistema sólo mientras el usuario no haya elegido a mano.
export function watchSystemTheme(callback) {
    const mq = window.matchMedia('(prefers-color-scheme: dark)');
    const handler = (event) => {
        if (localStorage.getItem(STORAGE_KEY)) return;
        callback(event.matches ? 'dark' : 'light');
    };
    mq.addEventListener('change', handler);
    return () => mq.removeEventListener('change', handler);
}
