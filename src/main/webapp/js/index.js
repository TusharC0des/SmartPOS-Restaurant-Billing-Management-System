// Updated Navigation Function
function goToCustomize(name, price, image, desc) {
    const itemToCustomize = { name, price, image, desc };
    // Save the data to localStorage instead of the URL to avoid Error 431
    localStorage.setItem('selectedItem', JSON.stringify(itemToCustomize));
    window.location.href = "customize.jsp";
}

window.onload = function() {
    const menuGrid = document.getElementById('menuGrid');
    const savedItems = JSON.parse(localStorage.getItem('myMenu')) || [];

    savedItems.forEach(item => {
        // Escape quotes to prevent breaking the HTML
        const escapedName = item.name.replace(/'/g, "\\'");
        const escapedDesc = item.desc.replace(/'/g, "\\'");
        const imgPath = item.image; // This could be a very long Base64 string

        const cardHTML = `
            <div class="card menu-card">
                <div class="card-img-container">
                    <img src="${imgPath}" class="card-img-top">
                    <div class="hover-overlay" onclick="goToCustomize('${escapedName}', ${item.price}, '${imgPath}', '${escapedDesc}')">
                        <div class="plus-circle"><i class="fa-solid fa-plus"></i></div>
                    </div>
                    <span class="price">₹${item.price}</span>
                </div>
                <div class="card-body d-flex flex-column">
                    <h6>${item.name}</h6>
                    <p>${item.desc.substring(0, 35)}...</p>
                    <div class="card-bottom">
                        <span class="badge-text ${item.category.toLowerCase()}">${item.category.toUpperCase()}</span>
                        <a href="javascript:void(0)" class="order-link" onclick="goToCustomize('${escapedName}', ${item.price}, '${imgPath}', '${escapedDesc}')">
                            Add to order <i class="fa-solid fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>`;
        menuGrid.insertAdjacentHTML('beforeend', cardHTML);
    });
};