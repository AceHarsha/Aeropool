/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./apps/web/src/**/*.{js,ts,jsx,tsx,mdx}",
    "./apps/web/src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./apps/web/src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./apps/web/src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        navy: {
          900: '#0B1730',
          800: '#101F3C',
          700: '#1A2E56',
        },
        electric: {
          500: '#2563EB',
          600: '#1D4ED8',
        },
        sky: {
          400: '#38BDF8',
          500: '#06B6D4',
        },
        surface: '#FFFFFF',
        bg: '#F7FAFC',
      },
      borderRadius: {
        '2xl': '1rem',
        '3xl': '1.5rem',
      },
    },
  },
  plugins: [],
};
