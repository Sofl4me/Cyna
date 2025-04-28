/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/**/*.{js,jsx,ts,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        // Personnalisez vos couleurs ici
        'primary': '#3490dc',
        'secondary': '#ffed4a',
      },
      spacing: {
        // Personnalisez vos espacements si nécessaire
      }
    },
  },
  plugins: [],
}
