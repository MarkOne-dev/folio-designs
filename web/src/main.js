import init, { run } from './wasm/folio_designs_web.js';

async function start() {
  try {
    await init();
    run();
    document.querySelector('#loading')?.remove();
  } catch (error) {
    const loading = document.querySelector('#loading');
    if (loading) loading.textContent = `Unable to start the GPUI gallery: ${error.message}`;
    console.error(error);
  }
}

start();
