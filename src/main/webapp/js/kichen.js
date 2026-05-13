document.addEventListener('DOMContentLoaded', () => {
    const board = document.querySelector('.kitchen-board');

    if (!board) {
        console.error("Error: .kitchen-board not found in HTML!");
        return;
    }

    board.addEventListener('click', (e) => {
        // Find the button or the closest element to handle icon clicks
        const btn = e.target.closest('.btn-action');
        if (!btn) return;

        const card = btn.closest('.order-card');
        if (!card) return;

        console.log("Button clicked:", btn.innerText, "for Card:", card.querySelector('span').innerText);

        if (btn.classList.contains('btn-start')) {
            moveToPreparing(card);
        } else if (btn.classList.contains('btn-ready')) {
            moveToReady(card);
        } else if (btn.classList.contains('btn-complete')) {
            card.remove();
            updateCounts();
        }
    });

    updateCounts();
});

function moveToPreparing(card) {
    const prepColumn = document.getElementById('preparingList');
    if (!prepColumn) return console.error("preparingList ID not found!");

    const header = card.querySelector('.card-header-status');
    const btn = card.querySelector('.btn-action');

    header.className = 'card-header-status bg-blue'; // Change to Blue
    btn.className = 'btn-action btn-ready';          // Change Button logic
    btn.innerText = 'Mark Ready';

    prepColumn.appendChild(card);
    updateCounts();
}

function moveToReady(card) {
    const readyColumn = document.getElementById('readyList');
    if (!readyColumn) return console.error("readyList ID not found!");

    const header = card.querySelector('.card-header-status');
    const btn = card.querySelector('.btn-action');

    header.className = 'card-header-status bg-green'; // Change to Green
    btn.className = 'btn-action btn-complete';       // Change Button logic
    btn.innerText = 'Complete Order';

    readyColumn.appendChild(card);
    updateCounts();
}

function updateCounts() {
    // Update the number pills in the headers
    const counts = {
        'count-new': 'newList',
        'count-prep': 'preparingList',
        'count-ready': 'readyList'
    };

    for (const [pillId, listId] of Object.entries(counts)) {
        const pill = document.getElementById(pillId);
        const list = document.getElementById(listId);
        if (pill && list) {
            pill.innerText = list.children.length;
        }
    }
}