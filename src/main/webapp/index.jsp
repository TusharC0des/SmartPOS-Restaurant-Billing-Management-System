<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Mahalaxmi Sandwich POS</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <!-- <link rel="stylesheet" href="<%=path%>/css/style.css">  -->
    <link rel="stylesheet" href="<%=path%>/css/style.css">

</head>

<body>

<div class="bucket-overlay" id="bucketOverlay" onclick="toggleBucket()"></div>

<div class="d-flex">

    <!-- SIDEBAR -->
    <div class="sidebar">
        <h4 class="logo mb-4">
            <i class="fa-solid fa-utensils"></i> Mahalaxmi
            <small>Sandwich Center</small>
        </h4>

        <ul class="menu-list list-unstyled">
            <li class="nav-item active">
                <a href="<%=path%>/index.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-table-columns"></i> Dashboard
                </a>
            </li>

            <li class="nav-item">
                <a href="<%=path%>/newMenu.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-plus"></i> New Menu
                </a>
            </li>

            <li class="nav-item">
                <a href="<%=path%>/dailyReport.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-chart-line"></i> Daily Report
                </a>
            </li>

            <h6 class="section-title">KITCHEN</h6>
            <li class="nav-item">
                <a href="<%=path%>/kitchenDisplay.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-display"></i> Kitchen Display
                </a>
            </li>

            <h6 class="section-title">MANAGEMENT</h6>
            <li class="nav-item">
                <a href="<%=path%>/inventory.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-box"></i> Stock Inventory
                </a>
            </li>

            <li class="nav-item">
                <a href="<%=path%>/staff.jsp" class="nav-link-custom">
                    <i class="fa-solid fa-users"></i> Staff Members
                </a>
            </li>
        </ul>

        <!-- ADMIN PROFILE -->
        <div class="admin-profile">
            <img src="<%=path%>/img/admin.jpg" class="rounded-circle" onerror="this.src='<%=path%>/img/placeholder.jpg'">
            <div>
                <strong>Admin Rajesh</strong><br>
                <small>Store Manager</small>
            </div>
            <a href="<%=path%>/login.jsp" class="logout-icon-small">
                <i class="fa-solid fa-right-from-bracket"></i>
            </a>
        </div>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content flex-grow-1">

        <!-- TOP BAR -->
        <div class="d-flex justify-content-between align-items-center mb-4">

            <input type="text" id="searchInput" class="form-control search-bar"
                   placeholder="Search menu items...">

            <div class="d-flex align-items-center gap-3">

                <i class="fa-regular fa-bell icon" onclick="toggleNotif()" style="cursor:pointer"></i>

                <button class="btn bucket-btn" onclick="toggleBucket()">
                    <i class="fa-solid fa-basket-shopping"></i> Bucket
                </button>

                <img src="<%=path%>/img/admin.jpg" class="rounded-circle" id="admin-top-img" onerror="this.src='<%=path%>/img/placeholder.jpg'">
            </div>
        </div>

        <!-- CATEGORY FILTER -->
        <div class="categories mb-4" id="categoryBox">
            <button class="btn active-cat" data-cat="all">All</button>
            <button class="btn" data-cat="veg">Veg</button>
            <button class="btn" data-cat="cheese">Cheese</button>
            <button class="btn" data-cat="grilled">Grilled</button>
            <button class="btn" data-cat="special">Special</button>
            <button class="btn" data-cat="beverages">Beverages</button>
        </div>

        <!-- MENU GRID -->
        <div class="menu-grid" id="menuGrid">
            <!-- Menu items will be added here -->
        </div>
    </div>
</div>

<!-- BUCKET SIDEBAR -->
<div class="bucket-sidebar" id="bucketSidebar">
    <div class="p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold m-0">Current Order</h5>
            <button class="btn btn-sm btn-close" onclick="toggleBucket()"></button>
        </div>
        <div id="bucketList"></div>
        <div class="mt-4 border-top pt-3">
            <div class="d-flex justify-content-between mb-3">
                <strong>Total:</strong>
                <strong id="bucketTotal">₹0</strong>
            </div>
            <a href="<%=path%>/checkout.jsp" class="btn btn-orange w-100 text-decoration-none" style="display:block; text-align:center;">
                <i class="fa-solid fa-credit-card me-2"></i> Checkout
            </a>
        </div>
    </div>
</div>

<!-- SCRIPTS -->
<script>

    window.addEventListener('load', function() {
        loadMenuItems();
    });

    /* ================= LOAD MENU ================= */
    function loadMenuItems() {

        fetch('<%=path%>/getMenuServlet')
            .then(res => res.json())
            .then(data => {

                const menuGrid = document.getElementById("menuGrid");
                menuGrid.innerHTML = "";

                data.forEach(item => {

                    const card = document.createElement("div");
                    card.className = "card";
                    card.setAttribute("data-category", item.category.toLowerCase());

                    card.innerHTML = `
                <div class="card-img">
                    <img src="<%=path%>/img/${item.imagePath}"
                         data-id="${item.id}"
                         data-name="${item.itemName}"
                         data-price="${item.price}"
                         data-category="${item.category}"
                         data-desc="${item.description}"
                         onerror="this.src='<%=path%>/img/placeholder.jpg'">

                    <div class="card-overlay"
                        onclick="openModal(this.parentElement.querySelector('img'))">
                        <div class="plus-btn">
                            <i class="fa fa-plus"></i>
                        </div>
                    </div>

                    <div class="price">₹${item.price}</div>
                </div>

                <div class="card-body">
                    <h4>${item.itemName}</h4>
                    <p>${item.description}</p>

                    <div class="card-footer">
                        <span class="badge ${item.category.toLowerCase()}">
                            ${item.category.toUpperCase()}
                        </span>

                        <button class="add-btn"
                            onclick="openModal(this.closest('.card').querySelector('img'))">
                            Add to order →
                        </button>
                    </div>
                </div>
            `;

                    menuGrid.appendChild(card);
                });

            })
            .catch(err => console.log(err));
    }

    /* ================= MODAL ================= */
    function openModal(img) {
        const params = new URLSearchParams({
            itemId: img.dataset.id,
            itemName: img.dataset.name,
            price: img.dataset.price,
            image: img.src,
            category: img.dataset.category,
            desc: img.dataset.desc
        });

        window.location.href = "<%=path%>/customize.jsp?" + params.toString();
    }

    /* ================= SEARCH ================= */
    document.getElementById("searchInput").addEventListener("input", function () {
        const search = this.value.toLowerCase();
        document.querySelectorAll(".card").forEach(card => {
            const name = card.querySelector("h4").textContent.toLowerCase();
            card.style.display = name.includes(search) ? "block" : "none";
        });
    });

    /* ================= CATEGORY FILTER ================= */
    document.querySelectorAll('.categories .btn').forEach(btn => {
        btn.addEventListener('click', function () {

            document.querySelectorAll('.categories .btn')
                .forEach(b => b.classList.remove('active-cat'));

            this.classList.add('active-cat');

            const selected = this.dataset.cat;

            document.querySelectorAll(".card").forEach(card => {
                if (selected === "all") {
                    card.style.display = "block";
                } else {
                    card.style.display =
                        card.dataset.category === selected ? "block" : "none";
                }
            });
        });
    });
    /* ================= BUCKET ================= */
    function toggleBucket() {
        const sidebar = document.getElementById("bucketSidebar");
        const overlay = document.getElementById("bucketOverlay");
        sidebar.classList.toggle("open");
        overlay.classList.toggle("active");
    }

    /* ================= NOTIFICATION ================= */
    function toggleNotif() {
        // You can replace this with a proper notification panel if you have one
        alert("No new notifications.");
    }

    /* ================= BUCKET LOGIC ================= */
    let bucket = JSON.parse(localStorage.getItem("mahalaxmi_bucket") || "[]");

    function saveBucket() {
        localStorage.setItem("mahalaxmi_bucket", JSON.stringify(bucket));
    }

    function addToBucket(id, name, price, qty) {
        id = String(id);
        const existing = bucket.find(i => i.id === id);
        if (existing) {
            existing.qty += qty;
        } else {
            bucket.push({ id, name, price: parseFloat(price), qty: parseInt(qty) });
        }
        saveBucket();
        renderBucket();
    }

    function renderBucket() {
        const list = document.getElementById("bucketList");
        const total = document.getElementById("bucketTotal");

        if (bucket.length === 0) {
            list.innerHTML = `<p class="text-muted text-center mt-3">No items added yet.</p>`;
            total.textContent = "₹0";
            return;
        }

        let sum = 0;
        list.innerHTML = bucket.map(item => {
            const subtotal = item.price * item.qty;
            sum += subtotal;
            return `
        <div class="d-flex justify-content-between align-items-center mb-2 border-bottom pb-2">
            <div>
                <strong>${item.name}</strong><br>
                <small>₹${item.price} × ${item.qty}</small>
            </div>
            <div class="d-flex align-items-center gap-2">
                <span>₹${subtotal}</span>
                <button class="btn btn-sm btn-danger" onclick="removeFromBucket('${item.id}')">
                    <i class="fa fa-trash"></i>
                </button>
            </div>
        </div>`;
        }).join("");

        total.textContent = "₹" + sum;
    }

    function removeFromBucket(id) {
        bucket = bucket.filter(i => i.id !== id);
        saveBucket();
        renderBucket();
    }

    // Render on page load from localStorage
    renderBucket();

    // Listen for cart updates from customize.jsp
    window.addEventListener('load', function() {
        loadMenuItems();

        // Auto-open bucket if redirected from customize.jsp
        if (new URLSearchParams(window.location.search).get("openBucket") === "true") {
            toggleBucket();
        }
    });

</script>

</body>
</html>
