/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './*.md',
    './_layouts/**/*.html',
    './_includes/**/*.html',
    './_posts/**/*.md',
  ],
  theme: {
    extend: {
      fontFamily: {
        orbitron: ['Orbitron', 'sans-serif'],
        rajdhani: ['Rajdhani', 'sans-serif'],
        mono: ['JetBrains Mono', 'ui-monospace', 'SFMono-Regular', 'monospace'],
      },
      colors: {
        cyber: {
          black: '#05070e',
          card: '#0d1424',
          cyan: '#00f0ff',
          pink: '#ff007f',
          purple: '#a855f7',
          border: 'rgba(0, 240, 255, 0.22)',
        },
      },
      boxShadow: {
        'neon-cyan': '0 0 24px rgba(0, 240, 255, 0.2)',
        'neon-pink': '0 0 24px rgba(255, 0, 127, 0.22)',
      },
    },
  },
  plugins: [],
};
