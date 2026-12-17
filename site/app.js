const engineSelect = document.querySelector('#engine-select');
const engineLabels = document.querySelectorAll('[data-engine-label]');

const entrypointNames = {
  html: 'folio-cover',
  typst: '#folio-cover',
  latex: '\\folioCover',
  tectonic: '\\folioCover',
  quarto: '.cover',
  pandoc: '.cover'
};

function updateEnginePreview() {
  const engine = engineSelect.value;
  engineLabels.forEach((label) => {
    label.textContent = entrypointNames[engine];
  });
  document.documentElement.dataset.engine = engine;
}

engineSelect.addEventListener('change', updateEnginePreview);
updateEnginePreview();
