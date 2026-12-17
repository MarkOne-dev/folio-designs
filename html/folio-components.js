class FolioCallout extends HTMLElement {
  connectedCallback() {
    const kind = this.getAttribute('kind') || 'info';
    const title = this.getAttribute('title') || kind[0].toUpperCase() + kind.slice(1);
    this.classList.add('folio-callout', `folio-callout-${kind}`);
    const content = this.innerHTML;
    this.innerHTML = `<div class="folio-callout-title"></div><div class="folio-callout-content"></div>`;
    this.querySelector('.folio-callout-title').textContent = title;
    this.querySelector('.folio-callout-content').innerHTML = content;
  }
}

class FolioCodeBlock extends HTMLElement {
  connectedCallback() {
    this.classList.add('folio-code-block');
    const language = this.getAttribute('language');
    if (language) this.setAttribute('data-language', language);
  }
}

class FolioHeader extends HTMLElement { connectedCallback() { this.classList.add('folio-header'); } }
class FolioFooter extends HTMLElement { connectedCallback() { this.classList.add('folio-footer'); } }
class FolioQuote extends HTMLElement { connectedCallback() { this.classList.add('folio-quote'); } }
class FolioTable extends HTMLElement { connectedCallback() { this.classList.add('folio-table'); } }

customElements.define('folio-callout', FolioCallout);
customElements.define('folio-code-block', FolioCodeBlock);
customElements.define('folio-header', FolioHeader);
customElements.define('folio-footer', FolioFooter);
customElements.define('folio-quote', FolioQuote);
customElements.define('folio-table', FolioTable);
