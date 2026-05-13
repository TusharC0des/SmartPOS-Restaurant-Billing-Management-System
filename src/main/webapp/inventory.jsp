<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Stock Inventory - Mahalaxmi</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <link rel="stylesheet" href="<%=path%>/css/style.css">
</head>

<body>

<div class="d-flex">
    <!-- SIDEBAR -->
    <div class="sidebar">
        <h4 class="logo mb-4">
            <i class="fa-solid fa-utensils"></i> Mahalaxmi
            <small>Sandwich Center</small>
        </h4>

        <ul class="menu-list list-unstyled">
            <li class="nav-item">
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
            <li class="nav-item active">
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
            <img src="<%=path%>/img/admin.jpg" class="rounded-circle">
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
        <div class="container-fluid">
            
            <!-- PAGE HEADER -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h4 class="fw-bold m-0">Stock Inventory</h4>
                    <p class="text-muted small m-0">Track materials and supplies availability</p>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <input type="text" id="searchInventory" class="form-control search-bar-inv" placeholder="Search items...">
                    <i class="fa-regular fa-bell icon" style="cursor: pointer;"></i>
                    <img src="<%=path%>/img/admin.jpg" class="rounded-circle" style="width: 40px; height: 40px;">
                </div>
            </div>

            <!-- STAT CARDS -->
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card stat-card-inv p-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="icon-circle bg-red-soft text-danger">
                                <i class="fa-solid fa-triangle-exclamation"></i>
                            </div>
                            <div>
                                <small class="text-muted fw-bold">LOW STOCK</small>
                                <h4 class="fw-bold m-0" id="lowStockCount">0 Items</h4>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card-inv p-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="icon-circle bg-blue-soft text-primary">
                                <i class="fa-solid fa-box-archive"></i>
                            </div>
                            <div>
                                <small class="text-muted fw-bold">TOTAL</small>
                                <h4 class="fw-bold m-0" id="totalProductsCount">0 Items</h4>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card-inv p-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="icon-circle bg-green-soft text-success">
                                <i class="fa-solid fa-indian-rupee-sign"></i>
                            </div>
                            <div>
                                <small class="text-muted fw-bold">VALUE</small>
                                <h4 class="fw-bold m-0" id="inventoryValue">₹0</h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- INVENTORY ITEMS -->
            <div class="row g-4" id="inventoryGrid">
                <!-- Populated by JS -->
            </div>
        </div>
    </div>
</div>

<!-- SCRIPTS -->
<script>
    let allInventory = [];

    window.addEventListener('load', function() {
        loadInventory();
    });

    function loadInventory() {
        fetch('<%=path%>/getInventoryServlet')
            .then(response => response.json())
            .then(data => {
                allInventory = data;
                displayInventory(data);
                updateStats(data);
            })
            .catch(error => console.error('Error:', error));
    }

    function displayInventory(items) {
        const grid = document.getElementById('inventoryGrid');
        grid.innerHTML = '';

        items.forEach(item => {
            const statusClass = item.status === 'low' ? 'low' : item.status === 'out' ? 'out' : 'in';
            const statusText = item.status === 'low' ? 'LOW STOCK' : item.status === 'out' ? 'OUT OF STOCK' : 'IN STOCK';
            const progressColor = item.status === 'low' ? 'bg-orange' : item.status === 'out' ? 'bg-danger' : 'bg-success';

            const card = `
                <div class="col-md-3">
                    <div class="card p-3">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div><i class="fa-solid fa-box"></i></div>
                            <span class="badge bg-${statusClass}">${statusText}</span>
                        </div>
                        <h6 class="fw-bold mb-1">${item.itemName}</h6>
                        <small class="text-muted d-block mb-3">${item.category}</small>
                        <div class="d-flex justify-content-between small fw-bold mb-1">
                            <span>${item.currentQuantity}</span>
                            <span class="text-muted">Min: ${item.minQuantity}</span>
                        </div>
                        <div class="progress mb-3" style="height: 6px;">
                            <div class="progress-bar ${progressColor}" style="width: ${item.stockPercentage}%"></div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top">
                            <small class="text-muted">${item.lastUpdated}</small>
                            <button class="btn btn-sm" onclick="editInventoryItem(${item.id})">
                                <i class="fa-solid fa-pen"></i>
                            </button>
                        </div>
                    </div>
                </div>
            `;
            grid.innerHTML += card;
        });
    }

    function updateStats(items) {
        const lowStockItems = items.filter(i => i.status === 'low' || i.status === 'out').length;
        const totalValue = items.reduce((sum, i) => sum + i.totalValue, 0);

        document.getElementById('lowStockCount').textContent = lowStockItems + ' Items';
        document.getElementById('totalProductsCount').textContent = items.length + ' Items';
        document.getElementById('inventoryValue').textContent = '₹' + totalValue.toFixed(2);
    }

    document.getElementById('searchInventory').addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const cards = document.querySelectorAll('.col-md-3');
        
        cards.forEach(card => {
            const text = card.textContent.toLowerCase();
            card.style.display = text.includes(searchTerm) ? 'block' : 'none';
        });
    });

    function editInventoryItem(itemId) {
        const quantity = prompt('Enter new quantity:');
        if (quantity) {
            fetch('<%=path%>/updateInventoryServlet', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify({itemId: itemId, quantity: quantity})
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    loadInventory();
                    alert('Inventory updated!');
                }
            })
            .catch(error => console.error('Error:', error));
        }
    }
</script>

</body>
</html>
