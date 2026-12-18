import init, { run } from './wasm/folio_designs_web.js';

function showError(error) {
  const loading = document.querySelector('#loading');
  if (!loading) return;
  loading.classList.add('error');
  loading.textContent = `Unable to start the GPUI gallery: ${error?.message || error}`;
}

async function start() {
  try {
    await init();
    run();
    const canvas = await new Promise((resolve, reject) => {
      const existing = document.querySelector('canvas');
      if (existing) return resolve(existing);
      const observer = new MutationObserver(() => {
        const element = document.querySelector('canvas');
        if (element) {
          observer.disconnect();
          resolve(element);
        }
      });
      observer.observe(document.body, { childList: true });
      setTimeout(() => {
        observer.disconnect();
        reject(new Error('GPUI did not create a canvas within 10 seconds.'));
      }, 10000);
    });
    canvas.setAttribute('aria-label', 'Folio Designs component gallery');
    document.querySelector('#loading')?.remove();
  } catch (error) {
    showError(error);
    console.error(error);
  }
}

window.addEventListener('error', (event) => showError(event.error || event.message));
window.addEventListener('unhandledrejection', (event) => showError(event.reason));
start();
