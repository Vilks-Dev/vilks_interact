const container = document.getElementById('interact-container');
const interactBox = container.querySelector('.interact-box');
const keyText = container.querySelector('.key-text');
const labelText = container.querySelector('.label-text');

let isVisible = false;
let hideTimeout = null;

function setTheme(theme) {
    interactBox.className = 'interact-box';
    interactBox.classList.add(`theme-${theme || 'blue'}`);
}

function show(data) {
    if (hideTimeout) {
        clearTimeout(hideTimeout);
        hideTimeout = null;
    }

    keyText.textContent = data.key || 'E';
    labelText.textContent = data.label || 'Interagir';
    setTheme(data.theme);
    
    interactBox.classList.remove('hiding');
    container.classList.remove('hidden');
    isVisible = true;
}

function hide() {
    if (!isVisible) return;
    
    interactBox.classList.add('hiding');
    
    hideTimeout = setTimeout(() => {
        container.classList.add('hidden');
        interactBox.classList.remove('hiding');
        isVisible = false;
        hideTimeout = null;
    }, 100);
}

window.addEventListener('message', (event) => {
    const data = event.data;
    
    switch (data.action) {
        case 'show':
            show(data);
            break;
        case 'hide':
            hide();
            break;
    }
});
