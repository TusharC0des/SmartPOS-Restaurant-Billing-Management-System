<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - Mahalaxmi POS</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- Your existing CSS -->
    <link rel="stylesheet" href="<%=path%>/css/style.css">

    <style>
        /* ── PAGE HEADER ── */
        .page-header {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 28px;
        }
        .back-btn {
            width: 38px; height: 38px;
            border-radius: 50%;
            background: #fff;
            border: 1px solid #ddd;
            display: flex; align-items: center; justify-content: center;
            color: #1f2a40;
            text-decoration: none;
            font-size: 14px;
            transition: 0.3s ease;
            flex-shrink: 0;
        }
        .back-btn:hover { background: #ff5c1c; color: #fff; border-color: #ff5c1c; }
        .page-header h4 { font-size: 20px; font-weight: 700; color: #1f2a40; margin: 0; }
        .page-header small { color: #888; font-size: 12px; }

        /* ── LAYOUT ── */
        .checkout-layout {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: 24px;
            align-items: start;
        }

        /* ── SECTION CARDS ── */
        .co-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }
        .co-card-title {
            font-size: 14px;
            font-weight: 700;
            color: #1f2a40;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
            border-bottom: 1px solid #f0f0f0;
            padding-bottom: 12px;
        }
        .co-card-title i { color: #ff5c1c; }

        /* ── ORDER ITEMS ── */
        .order-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #f4f6f9;
        }
        .order-item:last-child { border-bottom: none; }

        .item-num {
            width: 26px; height: 26px;
            border-radius: 50%;
            background: #fff3ee;
            color: #ff5c1c;
            font-size: 11px; font-weight: 700;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .item-info { flex-grow: 1; }
        .item-info strong { font-size: 13px; font-weight: 700; color: #1f2a40; display: block; }
        .item-info small  { font-size: 11px; color: #888; }

        .item-qty-ctrl { display: flex; align-items: center; gap: 8px; }
        .qty-mini-btn {
            width: 26px; height: 26px;
            border-radius: 50%;
            border: 1.5px solid #ddd;
            background: #fff;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center;
            font-size: 11px; color: #1f2a40;
            transition: 0.2s ease;
        }
        .qty-mini-btn:hover { border-color: #ff5c1c; color: #ff5c1c; }
        .qty-mini-val { font-weight: 700; font-size: 13px; min-width: 20px; text-align: center; color: #1f2a40; }

        .item-price { font-weight: 800; font-size: 13px; color: #1f2a40; min-width: 65px; text-align: right; }
        .remove-item { color: #ddd; cursor: pointer; font-size: 13px; transition: 0.2s; margin-left: 4px; }
        .remove-item:hover { color: #dc3545; }

        .empty-cart { text-align: center; padding: 36px 20px; color: #888; }
        .empty-cart i { font-size: 2rem; color: #ddd; margin-bottom: 10px; display: block; }
        .empty-cart a { color: #ff5c1c; text-decoration: none; font-weight: 600; }

        /* ── INPUTS ── */
        .input-custom {
            width: 100%; padding: 10px 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-family: 'Segoe UI', sans-serif;
            font-size: 13px;
            background: #f4f6f9;
            color: #1f2a40;
            transition: border-color 0.2s;
            outline: none;
        }
        .input-custom:focus { border-color: #ff5c1c; background: #fff; }
        .form-label-custom {
            font-size: 11px; font-weight: 700; color: #888;
            letter-spacing: 0.8px; text-transform: uppercase;
            display: block; margin-bottom: 6px;
        }

        /* ── ORDER TYPE ── */
        .order-type-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
        }
        .order-type-btn {
            border: 1.5px solid #ddd;
            border-radius: 10px;
            padding: 14px 10px;
            text-align: center;
            cursor: pointer;
            font-size: 12px; font-weight: 600;
            color: #666;
            background: #f4f6f9;
            transition: 0.2s ease;
        }
        .order-type-btn i { display: block; font-size: 18px; margin-bottom: 6px; color: #aaa; }
        .order-type-btn:hover { border-color: #ff5c1c; color: #ff5c1c; background: #fff3ee; }
        .order-type-btn.active { border-color: #ff5c1c; background: #fff3ee; color: #ff5c1c; }
        .order-type-btn.active i { color: #ff5c1c; }

        /* ── PAYMENT ── */
        .payment-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; }
        .pay-card {
            border: 1.5px solid #ddd;
            border-radius: 10px;
            padding: 16px 10px;
            text-align: center;
            cursor: pointer;
            background: #f4f6f9;
            transition: 0.2s ease;
            position: relative;
        }
        .pay-card:hover  { border-color: #ff5c1c; background: #fff3ee; }
        .pay-card.selected {
            border-color: #ff5c1c;
            background: #fff3ee;
            box-shadow: 0 0 0 3px rgba(255,92,28,0.12);
        }
        .pay-card .check-mark {
            position: absolute; top: 7px; right: 7px;
            width: 16px; height: 16px; border-radius: 50%;
            background: #ff5c1c; color: #fff; font-size: 9px;
            display: none; align-items: center; justify-content: center;
        }
        .pay-card.selected .check-mark { display: flex; }
        .pay-icon  { font-size: 22px; margin-bottom: 6px; }
        .pay-label { font-size: 12px; font-weight: 600; color: #1f2a40; }

        /* Cash */
        #cashBox { display: none; margin-top: 14px; }
        .change-display {
            margin-top: 10px; padding: 10px 14px;
            background: #f0fdf4; border-radius: 8px;
            border: 1px solid #bbf7d0;
            display: flex; justify-content: space-between; align-items: center;
        }
        .change-display span { font-size: 13px; font-weight: 600; }

        /* UPI */
        #upiBox {
            display: none; margin-top: 14px; padding: 18px;
            background: #fff3ee; border-radius: 10px;
            text-align: center; border: 1.5px dashed #ff5c1c;
        }
        #upiBox .qr-placeholder {
            width: 110px; height: 110px; background: #fff;
            border-radius: 8px; margin: 0 auto 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; color: #ddd;
        }
        #upiBox p      { font-size: 12px; color: #888; margin: 2px 0; }
        #upiBox strong { color: #ff5c1c; font-size: 13px; }

        /* ── SUMMARY PANEL ── */
        .summary-panel {
            background: #fff; border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            overflow: hidden; position: sticky; top: 24px;
        }
        .summary-header { background: #1f2a40; padding: 18px 20px; color: #fff; }
        .summary-header h5 { font-size: 15px; font-weight: 700; margin: 0; }
        .summary-header small { color: #888; font-size: 11px; }

        .summary-body { padding: 18px 20px; }
        .summary-row {
            display: flex; justify-content: space-between;
            align-items: center; margin-bottom: 12px; font-size: 13px;
        }
        .summary-row .label { color: #888; }
        .summary-row.total {
            border-top: 1.5px dashed #ddd;
            margin-top: 14px; padding-top: 14px;
            font-size: 15px; font-weight: 800; color: #1f2a40;
        }
        .summary-row.total .val { color: #ff5c1c; font-size: 18px; }

        .discount-pill {
            background: #d4edda; color: #28a745;
            font-size: 10px; font-weight: 700;
            padding: 2px 8px; border-radius: 20px;
        }

        .place-order-btn {
            width: 100%; padding: 13px;
            background-color: #ff5c1c; color: #fff;
            border: none; border-radius: 10px;
            font-size: 14px; font-weight: 700;
            cursor: pointer; transition: 0.3s ease;
            display: flex; align-items: center; justify-content: center; gap: 8px;
            margin-top: 18px; font-family: 'Segoe UI', sans-serif;
        }
        .place-order-btn:hover:not(:disabled) { background-color: #d94c20; }
        .place-order-btn:disabled { background-color: #ccc; cursor: not-allowed; }

        .secure-note { text-align: center; margin-top: 12px; font-size: 11px; color: #aaa; }

        /* ── SUCCESS OVERLAY ── */
        .success-overlay {
            position: fixed; inset: 0;
            background: rgba(31,42,64,0.75);
            z-index: 9999; display: none;
            align-items: center; justify-content: center;
        }
        .success-overlay.show { display: flex; }
        .success-card {
            background: #fff; border-radius: 16px;
            padding: 40px 36px; text-align: center;
            max-width: 360px; width: 90%;
            animation: popIn 0.35s cubic-bezier(0.175,0.885,0.32,1.275) both;
        }
        @keyframes popIn {
            from { opacity:0; transform:scale(0.75); }
            to   { opacity:1; transform:scale(1); }
        }
        .success-icon {
            width: 72px; height: 72px; border-radius: 50%;
            background: #d4edda; border: 3px solid #28a745;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.8rem; color: #28a745; margin: 0 auto 16px;
        }
        .success-card h4 { font-size: 18px; font-weight: 700; color: #1f2a40; margin-bottom: 6px; }
        .success-card p  { font-size: 13px; color: #888; margin-bottom: 4px; }
        .order-id-badge {
            display: inline-block; background: #fff3ee; color: #ff5c1c;
            font-weight: 700; padding: 5px 16px; border-radius: 20px;
            font-size: 13px; margin: 10px 0 18px;
        }
        .success-actions { display: flex; gap: 10px; }
        .btn-receipt {
            flex: 1; padding: 10px; border: 1.5px solid #ddd;
            border-radius: 8px; background: #fff; cursor: pointer;
            font-size: 13px; font-weight: 600; color: #1f2a40;
            font-family: 'Segoe UI', sans-serif; transition: 0.2s;
        }
        .btn-receipt:hover { border-color: #ff5c1c; color: #ff5c1c; }
        .btn-new-order {
            flex: 1; padding: 10px; background: #ff5c1c; color: #fff;
            border: none; border-radius: 8px; cursor: pointer;
            font-size: 13px; font-weight: 700;
            font-family: 'Segoe UI', sans-serif; transition: 0.2s;
        }
        .btn-new-order:hover { background: #d94c20; }

        @media (max-width: 1024px) {
            .checkout-layout { grid-template-columns: 1fr; }
            .summary-panel   { position: static; }
        }
    </style>
</head>
<body>

<!-- SUCCESS OVERLAY -->
<div class="success-overlay" id="successOverlay">
    <div class="success-card">
        <div class="success-icon"><i class="fa-solid fa-check"></i></div>
        <h4>Order Placed! 🎉</h4>
        <p>Sent to kitchen successfully.</p>
        <div class="order-id-badge" id="orderIdBadge">#ORD-0001</div>
        <p id="successPayInfo" style="font-size:12px; color:#aaa; margin-bottom:16px;"></p>
        <div class="success-actions">
            <button class="btn-receipt" onclick="printReceipt()">
                <i class="fa-solid fa-print me-1"></i> Receipt
            </button>
            <button class="btn-new-order" onclick="newOrder()">
                <i class="fa-solid fa-plus me-1"></i> New Order
            </button>
        </div>
    </div>
</div>

<div class="d-flex">

    <!-- SIDEBAR — identical to index.jsp -->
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
        <div class="admin-profile">
            <img src="<%=path%>/img/admin.jpg" class="rounded-circle"
                 onerror="this.src='<%=path%>/img/placeholder.jpg'">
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
    <div class="main-content">

        <div class="page-header">
            <a href="<%=path%>/index.jsp?openBucket=true" class="back-btn">
                <i class="fa-solid fa-arrow-left"></i>
            </a>
            <div>
                <h4>Checkout Order</h4>
                <small>Review items and confirm payment</small>
            </div>
        </div>

        <div class="checkout-layout">

            <!-- LEFT COLUMN -->
            <div>

                <!-- ORDER ITEMS -->
                <div class="co-card">
                    <div class="co-card-title">
                        <i class="fa-solid fa-basket-shopping"></i> Order Items
                    </div>
                    <div id="orderItemsList">
                        <div class="empty-cart">
                            <i class="fa-solid fa-basket-shopping"></i>
                            <p>Your cart is empty.<br>
                                <a href="<%=path%>/index.jsp">Add items →</a>
                            </p>
                        </div>
                    </div>
                </div>

                <!-- CUSTOMER INFO -->
                <div class="co-card">
                    <div class="co-card-title">
                        <i class="fa-solid fa-user"></i> Customer Info
                        <span style="font-weight:400; color:#aaa; font-size:11px;">(optional)</span>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label-custom">Customer Name</label>
                            <input type="text" id="custName" class="input-custom" placeholder="Walk-in Customer">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-custom">Phone Number</label>
                            <input type="tel" id="custPhone" class="input-custom" placeholder="e.g. 9876543210">
                        </div>
                    </div>
                </div>

                <!-- ORDER TYPE -->
                <div class="co-card">
                    <div class="co-card-title">
                        <i class="fa-solid fa-store"></i> Order Type
                    </div>
                    <div class="order-type-grid">
                        <div class="order-type-btn active" data-type="dine-in" onclick="selectOrderType(this)">
                            <i class="fa-solid fa-utensils"></i> Dine In
                        </div>
                        <div class="order-type-btn" data-type="takeaway" onclick="selectOrderType(this)">
                            <i class="fa-solid fa-bag-shopping"></i> Takeaway
                        </div>
                        <div class="order-type-btn" data-type="delivery" onclick="selectOrderType(this)">
                            <i class="fa-solid fa-motorcycle"></i> Delivery
                        </div>
                    </div>
                </div>

                <!-- PAYMENT METHOD -->
                <div class="co-card">
                    <div class="co-card-title">
                        <i class="fa-solid fa-credit-card"></i> Payment Method
                    </div>
                    <div class="payment-grid">
                        <div class="pay-card" data-method="cash" onclick="selectPayment(this)">
                            <div class="check-mark"><i class="fa-solid fa-check"></i></div>
                            <div class="pay-icon">💵</div>
                            <div class="pay-label">Cash</div>
                        </div>
                        <div class="pay-card" data-method="upi" onclick="selectPayment(this)">
                            <div class="check-mark"><i class="fa-solid fa-check"></i></div>
                            <div class="pay-icon">📱</div>
                            <div class="pay-label">UPI / QR</div>
                        </div>
                        <div class="pay-card" data-method="card" onclick="selectPayment(this)">
                            <div class="check-mark"><i class="fa-solid fa-check"></i></div>
                            <div class="pay-icon">💳</div>
                            <div class="pay-label">Card</div>
                        </div>
                    </div>

                    <!-- Cash -->
                    <div id="cashBox">
                        <label class="form-label-custom mt-3">Cash Tendered (₹)</label>
                        <input type="number" id="cashTendered" class="input-custom"
                               placeholder="Enter amount received" oninput="calcChange()">
                        <div class="change-display" id="changeDisplay" style="display:none;">
                            <span><i class="fa-solid fa-coins me-1"></i> Return Change</span>
                            <span id="changeAmt">₹0</span>
                        </div>
                    </div>

                    <!-- UPI -->
                    <div id="upiBox">
                        <div class="qr-placeholder">
                            <i class="fa-solid fa-qrcode"></i>
                        </div>
                        <strong>Scan to Pay</strong>
                        <p>UPI ID: mahalaxmi@upi</p>
                        <p>Amount shown after order confirmation</p>
                    </div>
                </div>

            </div>

            <!-- RIGHT — SUMMARY -->
            <div>
                <div class="summary-panel">
                    <div class="summary-header">
                        <h5><i class="fa-solid fa-receipt me-2"></i>Order Summary</h5>
                        <small id="summaryCount">0 items</small>
                    </div>
                    <div class="summary-body">
                        <div class="summary-row">
                            <span class="label">Subtotal</span>
                            <span id="summSubtotal">₹0.00</span>
                        </div>
                        <div class="summary-row">
                            <span class="label">GST (5%)</span>
                            <span id="summGst">₹0.00</span>
                        </div>
                        <div class="summary-row">
                            <span class="label">Discount</span>
                            <span>
                                <span class="discount-pill">0%</span>
                                <span id="summDiscount" class="ms-1">-₹0.00</span>
                            </span>
                        </div>
                        <div class="summary-row total">
                            <span>Grand Total</span>
                            <span class="val" id="summTotal">₹0.00</span>
                        </div>

                        <button class="place-order-btn" id="placeOrderBtn"
                                onclick="placeOrder()" disabled>
                            <i class="fa-solid fa-check-circle"></i> Place Order
                        </button>

                        <div class="secure-note">
                            <i class="fa-solid fa-shield-halved me-1"></i>
                            Order goes directly to the kitchen
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
    let bucket    = JSON.parse(localStorage.getItem("mahalaxmi_bucket") || "[]");
    let payMethod = null;
    let orderType = "dine-in";
    const GST     = 0.05;

    renderItems();
    updateSummary();

    function renderItems() {
        const list = document.getElementById("orderItemsList");
        if (bucket.length === 0) {
            list.innerHTML = `
                <div class="empty-cart">
                    <i class="fa-solid fa-basket-shopping"></i>
                    <p>Your cart is empty.<br>
                        <a href="<%=path%>/index.jsp">Add items →</a>
                    </p>
                </div>`;
            return;
        }
        list.innerHTML = bucket.map((item, idx) => `
            <div class="order-item" id="row-${item.id}">
                <div class="item-num">${idx + 1}</div>
                <div class="item-info">
                    <strong>${item.name}</strong>
                    <small>₹${item.price.toFixed(2)} each</small>
                </div>
                <div class="item-qty-ctrl">
                    <button class="qty-mini-btn" onclick="changeQty('${item.id}', -1)">
                        <i class="fa-solid fa-minus"></i>
                    </button>
                    <span class="qty-mini-val" id="qty-${item.id}">${item.qty}</span>
                    <button class="qty-mini-btn" onclick="changeQty('${item.id}', 1)">
                        <i class="fa-solid fa-plus"></i>
                    </button>
                </div>
                <div class="item-price" id="price-${item.id}">
                    ₹${(item.price * item.qty).toFixed(2)}
                </div>
                <i class="fa-solid fa-xmark remove-item" onclick="removeItem('${item.id}')"></i>
            </div>`).join("");
    }

    function changeQty(id, delta) {
        const item = bucket.find(i => i.id === String(id));
        if (!item) return;
        item.qty += delta;
        if (item.qty <= 0) { removeItem(id); return; }
        localStorage.setItem("mahalaxmi_bucket", JSON.stringify(bucket));
        document.getElementById("qty-"   + id).textContent = item.qty;
        document.getElementById("price-" + id).textContent =
            "₹" + (item.price * item.qty).toFixed(2);
        updateSummary();
    }

    function removeItem(id) {
        bucket = bucket.filter(i => i.id !== String(id));
        localStorage.setItem("mahalaxmi_bucket", JSON.stringify(bucket));
        renderItems();
        updateSummary();
    }

    function updateSummary() {
        const subtotal = bucket.reduce((s, i) => s + i.price * i.qty, 0);
        const gst      = subtotal * GST;
        const total    = subtotal + gst;
        const count    = bucket.reduce((s, i) => s + i.qty, 0);

        document.getElementById("summSubtotal").textContent = "₹" + subtotal.toFixed(2);
        document.getElementById("summGst").textContent      = "₹" + gst.toFixed(2);
        document.getElementById("summDiscount").textContent = "-₹0.00";
        document.getElementById("summTotal").textContent    = "₹" + total.toFixed(2);
        document.getElementById("summaryCount").textContent =
            count + " item" + (count !== 1 ? "s" : "");

        document.getElementById("placeOrderBtn").disabled =
            (bucket.length === 0 || !payMethod);

        if (payMethod === "cash") calcChange();
    }

    function selectOrderType(el) {
        document.querySelectorAll(".order-type-btn").forEach(b => b.classList.remove("active"));
        el.classList.add("active");
        orderType = el.dataset.type;
    }

    function selectPayment(el) {
        document.querySelectorAll(".pay-card").forEach(c => c.classList.remove("selected"));
        el.classList.add("selected");
        payMethod = el.dataset.method;
        document.getElementById("cashBox").style.display =
            payMethod === "cash" ? "block" : "none";
        document.getElementById("upiBox").style.display  =
            payMethod === "upi"  ? "block" : "none";
        updateSummary();
    }

    function calcChange() {
        const subtotal = bucket.reduce((s, i) => s + i.price * i.qty, 0);
        const total    = subtotal + subtotal * GST;
        const tendered = parseFloat(document.getElementById("cashTendered").value) || 0;
        const change   = tendered - total;
        const display  = document.getElementById("changeDisplay");
        const amt      = document.getElementById("changeAmt");

        if (tendered > 0) {
            display.style.display = "flex";
            amt.textContent = change >= 0
                ? "₹" + change.toFixed(2)
                : "⚠ Short ₹" + Math.abs(change).toFixed(2);
            amt.style.color = change >= 0 ? "#16a34a" : "#dc3545";
        } else {
            display.style.display = "none";
        }
    }

    function placeOrder() {
        if (bucket.length === 0 || !payMethod) return;

        const btn = document.getElementById("placeOrderBtn");
        btn.disabled = true;
        btn.innerHTML = `<i class="fa-solid fa-spinner fa-spin"></i> Processing...`;

        const subtotal = bucket.reduce((s, i) => s + i.price * i.qty, 0);
        const total    = subtotal + subtotal * 0.05;

        const payload = {
            paymentMethod: payMethod,
            orderType:     orderType,
            totalAmount:   parseFloat(total.toFixed(2)),
            items: bucket.map(i => ({
                id:    parseInt(i.id),
                qty:   i.qty,
                price: i.price
            }))
        };

        fetch('<%=path%>/placeOrderServlet', {
            method:  'POST',
            headers: { 'Content-Type': 'application/json' },
            body:    JSON.stringify(payload)
        })
            .then(res => res.json())
            .then(data => {
                if (!data.success) throw new Error(data.message);

                const orderId = "ORD-" + String(data.orderId).padStart(4, '0');
                document.getElementById("orderIdBadge").textContent = "#" + orderId;
                document.getElementById("successPayInfo").textContent =
                    "Paid via " + payMethod.toUpperCase() +
                    " · " + orderType.charAt(0).toUpperCase() + orderType.slice(1);

                // Push to kitchen via localStorage
                const kitchenOrder = {
                    id:        orderId,
                    dbId:      data.orderId,        // real DB id for status updates
                    type:      orderType,
                    notes:     document.getElementById("custName").value
                        ? "For: " + document.getElementById("custName").value : "",
                    status:    "pending",
                    createdAt: Date.now(),
                    items:     bucket.map(i => ({ name: i.name, qty: i.qty }))
                };

                let kitchenOrders = JSON.parse(localStorage.getItem("mahalaxmi_kitchen_orders") || "[]");
                kitchenOrders.unshift(kitchenOrder);
                localStorage.setItem("mahalaxmi_kitchen_orders", JSON.stringify(kitchenOrders));
                localStorage.setItem("mahalaxmi_new_order", JSON.stringify(kitchenOrder));

                localStorage.removeItem("mahalaxmi_bucket");
                document.getElementById("successOverlay").classList.add("show");
            })
            .catch(err => {
                btn.disabled = false;
                btn.innerHTML = `<i class="fa-solid fa-check-circle"></i> Place Order`;
                alert("Order failed: " + err.message);
            });
    }

    function newOrder()     { window.location.href = "<%=path%>/index.jsp"; }
    function printReceipt() { window.print(); }
</script>

</body>
</html>
