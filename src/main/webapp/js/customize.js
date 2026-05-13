/**
 * Data Retrieval: Checks localStorage first to handle large image strings.
 * Falls back to URL parameters if no local data is found.
 */
const selectedItem = JSON.parse(localStorage.getItem('selectedItem'));

let name, pricePerItem, image, desc;

if (selectedItem) {
    // Use data from localStorage (prevents HTTP 431)
    name = selectedItem.name;
    pricePerItem = parseInt(selectedItem.price);
    image = selectedItem.image;
    desc = selectedItem.desc;
} else {
    // Fallback to URL for original hardcoded cards
    const params = new URLSearchParams(window.location.search);
    name = params.get('name') || 'Item';
    pricePerItem = parseInt(params.get('price')) || 0;
    image = params.get('image') || '';
    desc = params.get('desc') || '';
}

// Populate UI Elements
document.getElementById('display-name').innerText = name;
document.getElementById('display-img').src = image;
document.getElementById('display-desc').innerText = desc;
document.getElementById('display-price-base').innerText = '₹' + pricePerItem;

let qty = 1;

/**
 * UI Sync: Updates quantity display and total calculation
 */
function updateUI() {
    document.getElementById('qty-count').innerText = qty;
    document.getElementById('total-price').innerText = '₹' + (pricePerItem * qty);
}

/**
 * Quantity Control: Increments or decrements with a minimum of 1
 */
function changeQty(n) {
    qty = Math.max(1, qty + n);
    updateUI();
}

/**
 * Finalization: Adds item to bucket and cleans up storage
 */
/**
 * Finalization: Adds item to bucket array and redirects with a flag
 */
function addToBucket() {
    const newItem = {
        name: name,
        price: pricePerItem,
        qty: qty,
        total: pricePerItem * qty,
        image: image,
        notes: document.getElementById('notes').value
    };

    // Add to Bucket Array
    let bucket = JSON.parse(localStorage.getItem('posBucket')) || [];
    bucket.push(newItem);
    localStorage.setItem('posBucket', JSON.stringify(bucket));

    // Clear temporary "selected" data
    localStorage.removeItem('selectedItem');
    
    // Redirect with flag to open the sidebar
    window.location.href = "index.jsp?openBucket=true";
}

// Initialize UI on script load
updateUI();