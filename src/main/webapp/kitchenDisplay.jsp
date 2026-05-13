<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kitchen Display - Mahalaxmi POS</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- Your existing CSS -->
    <link rel="stylesheet" href="<%=path%>/css/style.css">

    <style>
        /* ── KITCHEN PAGE SPECIFICS ── */
        .kitchen-topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 12px;
        }
        .kitchen-topbar h4 {
            font-size: 20px;
            font-weight: 700;
            color: #1f2a40;
            margin: 0;
        }
        .kitchen-topbar small { color: #888; font-size: 12px; display: block; }

        .live-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #d4edda;
            color: #28a745;
            font-size: 11px;
            font-weight: 700;
            padding: 5px 12px;
            border-radius: 20px;
            letter-spacing: 0.5px;
        }
        .live-dot {
            width: 7px; height: 7px;
            border-radius: 50%;
            background: #28a745;
            animation: blink 1.2s infinite;
        }
        @keyframes blink {
            0%,100% { opacity: 1; }
            50%      { opacity: 0.2; }
        }

        .clock {
            font-size: 13px;
            font-weight: 600;
            color: #1f2a40;
            background: #fff;
            padding: 8px 16px;
            border-radius: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
        }

        /* ── KANBAN BOARD ── */
        .kanban-board {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            align-items: start;
        }

        .kanban-col {
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
        }

        .kanban-header {
            padding: 14px 18px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .kanban-header .col-title {
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .kanban-header .col-count {
            font-size: 11px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 20px;
        }

        /* Column colors */
        .col-pending   .kanban-header { background: #fff3ee; }
        .col-pending   .kanban-header .col-title { color: #ff5c1c; }
        .col-pending   .kanban-header .col-title i { color: #ff5c1c; }
        .col-pending   .kanban-header .col-count { background: #ff5c1c; color: #fff; }

        .col-preparing .kanban-header { background: #fff8e1; }
        .col-preparing .kanban-header .col-title { color: #f59e0b; }
        .col-preparing .kanban-header .col-title i { color: #f59e0b; }
        .col-preparing .kanban-header .col-count { background: #f59e0b; color: #fff; }

        .col-ready     .kanban-header { background: #d4edda; }
        .col-ready     .kanban-header .col-title { color: #28a745; }
        .col-ready     .kanban-header .col-title i { color: #28a745; }
        .col-ready     .kanban-header .col-count { background: #28a745; color: #fff; }

        .kanban-body {
            background: #f4f6f9;
            min-height: 480px;
            padding: 14px;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .empty-col {
            text-align: center;
            padding: 40px 10px;
            color: #bbb;
            font-size: 12px;
        }
        .empty-col i { font-size: 1.8rem; display: block; margin-bottom: 8px; }

        /* ── ORDER CARD ── */
        .order-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.08);
            overflow: hidden;
            animation: slideIn 0.3s ease both;
            transition: box-shadow 0.2s, transform 0.2s;
        }
        .order-card:hover {
            box-shadow: 0 6px 16px rgba(0,0,0,0.12);
            transform: translateY(-2px);
        }
        @keyframes slideIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .order-card-header {
            padding: 10px 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f4f6f9;
        }
        .order-id {
            font-size: 13px;
            font-weight: 800;
            color: #1f2a40;
        }
        .order-type-pill {
            font-size: 10px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 20px;
        }
        .pill-dine    { background: #e1bee7; color: #8e24aa; }
        .pill-takeway { background: #d1ecf1; color: #17a2b8; }
        .pill-delivery{ background: #fff3cd; color: #856404; }

        .order-card-body { padding: 10px 14px; }

        .order-item-line {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 12px;
            color: #1f2a40;
            padding: 4px 0;
            border-bottom: 1px dashed #f0f0f0;
        }
        .order-item-line:last-child { border-bottom: none; }
        .order-item-line .qty-badge {
            background: #fff3ee;
            color: #ff5c1c;
            font-size: 10px;
            font-weight: 700;
            padding: 2px 7px;
            border-radius: 20px;
            margin-right: 6px;
        }
        .order-item-name { flex-grow: 1; }

        .order-notes {
            margin-top: 8px;
            padding: 6px 10px;
            background: #fffbea;
            border-radius: 6px;
            border-left: 3px solid #f59e0b;
            font-size: 11px;
            color: #666;
        }
        .order-notes i { color: #f59e0b; margin-right: 4px; }

        .order-card-footer {
            padding: 10px 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid #f4f6f9;
        }
        .order-timer {
            font-size: 11px;
            font-weight: 700;
            color: #888;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .order-timer.warn { color: #dc3545; }
        .order-timer i    { font-size: 10px; }

        /* Action buttons */
        .btn-action {
            font-size: 11px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
            border: none;
            cursor: pointer;
            transition: 0.2s ease;
            display: flex;
            align-items: center;
            gap: 5px;
            font-family: 'Segoe UI', sans-serif;
        }
        .btn-start  { background: #ff5c1c; color: #fff; }
        .btn-start:hover  { background: #d94c20; }
        .btn-ready  { background: #f59e0b; color: #fff; }
        .btn-ready:hover  { background: #d97706; }
        .btn-done   { background: #28a745; color: #fff; }
        .btn-done:hover   { background: #218838; }

        /* ── STATS BAR ── */
        .stats-bar {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #fff;
            border-radius: 12px;
            padding: 16px 18px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .stat-icon {
            width: 40px; height: 40px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px; flex-shrink: 0;
        }
        .stat-icon.orange { background: #fff3ee; color: #ff5c1c; }
        .stat-icon.yellow { background: #fff8e1; color: #f59e0b; }
        .stat-icon.green  { background: #d4edda; color: #28a745; }
        .stat-icon.blue   { background: #d1ecf1; color: #17a2b8; }

        .stat-val  { font-size: 20px; font-weight: 800; color: #1f2a40; line-height: 1; }
        .stat-label{ font-size: 11px; color: #888; margin-top: 2px; }

        /* ── DONE TOAST ── */
        .toast-done {
            position: fixed;
            bottom: 28px; right: 28px;
            background: #1f2a40;
            color: #fff;
            padding: 12px 20px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.2);
            z-index: 9999;
            transform: translateY(80px);
            opacity: 0;
            transition: all 0.3s ease;
        }
        .toast-done.show { transform: translateY(0); opacity: 1; }
        .toast-done i { color: #28a745; font-size: 16px; }

        @media (max-width: 1100px) {
            .kanban-board { grid-template-columns: 1fr 1fr; }
            .stats-bar    { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 700px) {
            .kanban-board { grid-template-columns: 1fr; }
            .stats-bar    { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</head>
<body>

<!-- DONE TOAST -->
<div class="toast-done" id="doneToast">
    <i class="fa-solid fa-circle-check"></i>
    <span id="toastMsg">Order marked as done!</span>
</div>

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
            <li class="nav-item active">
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

        <!-- TOP BAR -->
        <div class="kitchen-topbar">
            <div>
                <h4><i class="fa-solid fa-display me-2" style="color:#ff5c1c;"></i>Kitchen Display</h4>
                <small>Live order management board</small>
            </div>
            <div class="d-flex align-items-center gap-3">
                <span class="live-badge"><span class="live-dot"></span> LIVE</span>
                <span class="clock" id="liveClock">--:--:--</span>
                <button class="btn-action btn-start" onclick="addDemoOrder()" style="border-radius:20px; padding:8px 16px;">
                    <i class="fa-solid fa-plus"></i> Demo Order
                </button>
            </div>
        </div>

        <!-- STATS BAR -->
        <div class="stats-bar">
            <div class="stat-card">
                <div class="stat-icon orange"><i class="fa-solid fa-clock-rotate-left"></i></div>
                <div>
                    <div class="stat-val" id="statPending">0</div>
                    <div class="stat-label">Pending</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon yellow"><i class="fa-solid fa-fire-burner"></i></div>
                <div>
                    <div class="stat-val" id="statPreparing">0</div>
                    <div class="stat-label">Preparing</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green"><i class="fa-solid fa-bell-concierge"></i></div>
                <div>
                    <div class="stat-val" id="statReady">0</div>
                    <div class="stat-label">Ready</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon blue"><i class="fa-solid fa-circle-check"></i></div>
                <div>
                    <div class="stat-val" id="statDone">0</div>
                    <div class="stat-label">Done Today</div>
                </div>
            </div>
        </div>

        <!-- KANBAN BOARD -->
        <div class="kanban-board">

            <!-- PENDING -->
            <div class="kanban-col col-pending">
                <div class="kanban-header">
                    <div class="col-title">
                        <i class="fa-solid fa-hourglass-start"></i> PENDING
                    </div>
                    <span class="col-count" id="cntPending">0</span>
                </div>
                <div class="kanban-body" id="colPending">
                    <div class="empty-col" id="emptyPending">
                        <i class="fa-regular fa-clock"></i>
                        No pending orders
                    </div>
                </div>
            </div>

            <!-- PREPARING -->
            <div class="kanban-col col-preparing">
                <div class="kanban-header">
                    <div class="col-title">
                        <i class="fa-solid fa-fire-burner"></i> PREPARING
                    </div>
                    <span class="col-count" id="cntPreparing">0</span>
                </div>
                <div class="kanban-body" id="colPreparing">
                    <div class="empty-col" id="emptyPreparing">
                        <i class="fa-solid fa-fire-burner"></i>
                        Nothing cooking yet
                    </div>
                </div>
            </div>

            <!-- READY -->
            <div class="kanban-col col-ready">
                <div class="kanban-header">
                    <div class="col-title">
                        <i class="fa-solid fa-bell-concierge"></i> READY
                    </div>
                    <span class="col-count" id="cntReady">0</span>
                </div>
                <div class="kanban-body" id="colReady">
                    <div class="empty-col" id="emptyReady">
                        <i class="fa-solid fa-bell-concierge"></i>
                        No orders ready
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
    const STORAGE_KEY = "mahalaxmi_kitchen_orders";
    let orders    = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
    let doneCount = parseInt(localStorage.getItem("mahalaxmi_done_count") || "0");

    // Seed demo data only if truly empty (no real orders ever saved)
    if (orders.length === 0) {
        seedDemoOrders();
    }

    const DEMO_ITEMS = [
        ["Cheese Blast Triple", "Veg Delight", "Grilled Paneer"],
        ["Bombay Special", "Cold Coffee"],
        ["Chicken Tikka Sandwich", "French Fries"],
        ["Veg Grilled Sandwich", "Masala Chai"],
        ["Double Cheese", "Sprite"]
    ];
    const DEMO_TYPES = ["dine-in", "takeaway", "delivery"];
    const DEMO_NOTES = ["", "Extra spicy", "No onions", "Less salt", ""];

    function seedDemoOrders() {
        const now = Date.now();
        orders = [
            makeOrder("ORD-1001", "dine-in",   [["Cheese Blast Triple",1],["Cold Coffee",2]],  "Extra spicy", now - 8*60000,  "pending"),
            makeOrder("ORD-1002", "takeaway",   [["Veg Delight",2]],                            "",            now - 5*60000,  "pending"),
            makeOrder("ORD-1003", "delivery",   [["Grilled Paneer",1],["French Fries",1]],      "No onions",   now - 12*60000, "preparing"),
            makeOrder("ORD-1004", "dine-in",    [["Bombay Special",1],["Masala Chai",1]],       "",            now - 3*60000,  "ready"),
        ];
        saveOrders();
    }

    function makeOrder(id, type, itemPairs, notes, time, status) {
        return {
            id, type, notes, status,
            createdAt: time,
            items: itemPairs.map(([name, qty]) => ({ name, qty }))
        };
    }

    /* ── RENDER ── */
    function render() {
        // Always re-read from localStorage so same-tab updates show
        orders    = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
        doneCount = parseInt(localStorage.getItem("mahalaxmi_done_count") || "0");

        const pending   = orders.filter(o => o.status === "pending");
        const preparing = orders.filter(o => o.status === "preparing");
        const ready     = orders.filter(o => o.status === "ready");

        renderCol("colPending",   "emptyPending",   pending,   "No pending orders",   "fa-regular fa-clock");
        renderCol("colPreparing", "emptyPreparing", preparing, "Nothing cooking yet", "fa-solid fa-fire-burner");
        renderCol("colReady",     "emptyReady",      ready,     "No orders ready",     "fa-solid fa-bell-concierge");

        document.getElementById("cntPending").textContent   = pending.length;
        document.getElementById("cntPreparing").textContent = preparing.length;
        document.getElementById("cntReady").textContent     = ready.length;

        document.getElementById("statPending").textContent   = pending.length;
        document.getElementById("statPreparing").textContent = preparing.length;
        document.getElementById("statReady").textContent     = ready.length;
        document.getElementById("statDone").textContent      = doneCount;
    }

    function renderCol(colId, emptyId, list, emptyText, emptyIcon) {
        const col = document.getElementById(colId);
        col.querySelectorAll(".order-card").forEach(c => c.remove());

        if (list.length === 0) {
            document.getElementById(emptyId).style.display = "block";
            return;
        }
        document.getElementById(emptyId).style.display = "none";
        list.forEach(order => col.appendChild(buildCard(order)));
    }

    function buildCard(order) {
        const el      = document.createElement("div");
        el.className  = "order-card";
        el.id         = "card-" + order.id;

        const elapsed  = Math.floor((Date.now() - order.createdAt) / 60000);
        const warn     = elapsed >= 10;

        const typePill  = order.type === "dine-in" ? "pill-dine"
            : order.type === "takeaway" ? "pill-takeway"
                : "pill-delivery";
        const typeLabel = order.type === "dine-in" ? "Dine In"
            : order.type === "takeaway" ? "Takeaway"
                : "Delivery";

        const itemsHtml = order.items.map(i => `
            <div class="order-item-line">
                <span><span class="qty-badge">×${i.qty}</span>
                <span class="order-item-name">${i.name}</span></span>
            </div>`).join("");

        const notesHtml = order.notes
            ? `<div class="order-notes"><i class="fa-solid fa-note-sticky"></i> ${order.notes}</div>`
            : "";

        let actionBtn = "";
        if      (order.status === "pending")   actionBtn = `<button class="btn-action btn-start"  onclick="moveOrder('${order.id}','preparing')"><i class="fa-solid fa-fire-burner"></i> Start</button>`;
        else if (order.status === "preparing") actionBtn = `<button class="btn-action btn-ready"  onclick="moveOrder('${order.id}','ready')"><i class="fa-solid fa-bell-concierge"></i> Ready</button>`;
        else if (order.status === "ready")     actionBtn = `<button class="btn-action btn-done"   onclick="moveOrder('${order.id}','done')"><i class="fa-solid fa-check"></i> Done</button>`;

        el.innerHTML = `
            <div class="order-card-header">
                <span class="order-id">${order.id}</span>
                <span class="order-type-pill ${typePill}">${typeLabel}</span>
            </div>
            <div class="order-card-body">
                ${itemsHtml}
                ${notesHtml}
            </div>
            <div class="order-card-footer">
                <span class="order-timer ${warn ? 'warn' : ''}">
                    <i class="fa-regular fa-clock"></i>
                    <span>${elapsed}m ago</span>
                </span>
                ${actionBtn}
            </div>`;
        return el;
    }

    /* ── ACTIONS ── */
    function moveOrder(id, newStatus) {
        orders = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
        const order = orders.find(o => o.id === id);
        if (!order) return;

        const dbStatus = newStatus === "done" ? "completed" : newStatus;

        // Update DB status
        if (order.dbId) {
            fetch('<%=path%>/updateOrderStatusServlet', {
                method:  'POST',
                headers: { 'Content-Type': 'application/json' },
                body:    JSON.stringify({
                    orderId: order.dbId,   // matches your servlet: jsonRequest.get("orderId")
                    status:  dbStatus
                })
            })
                .then(res => res.json())
                .then(data => {
                    if (!data.success) console.log("DB update failed:", data.message);
                })
                .catch(err => console.log("Status update error:", err));
        }

        if (newStatus === "done") {
            orders = orders.filter(o => o.id !== id);
            doneCount++;
            localStorage.setItem("mahalaxmi_done_count", doneCount);
            showToast("Order " + id + " completed! ✅");
        } else {
            order.status = newStatus;
            showToast("Order " + id + " → " + newStatus);
        }
        saveOrders();
        render();
    }

    function addDemoOrder() {
        orders = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
        const num   = Math.floor(Math.random() * 9000) + 1000;
        const items = DEMO_ITEMS[Math.floor(Math.random() * DEMO_ITEMS.length)];
        const type  = DEMO_TYPES[Math.floor(Math.random() * DEMO_TYPES.length)];
        const notes = DEMO_NOTES[Math.floor(Math.random() * DEMO_NOTES.length)];

        orders.unshift({
            id: "ORD-" + num,
            type, notes,
            status: "pending",
            createdAt: Date.now(),
            items: items.map(name => ({ name, qty: Math.floor(Math.random() * 3) + 1 }))
        });
        saveOrders();
        render();
        showToast("New demo order added!");
    }

    /* ── HELPERS ── */
    function saveOrders() {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(orders));
    }

    function showToast(msg) {
        const t = document.getElementById("doneToast");
        document.getElementById("toastMsg").textContent = msg;
        t.classList.add("show");
        setTimeout(() => t.classList.remove("show"), 3000);
    }

    /* ── CLOCK ── */
    function updateClock() {
        const now = new Date();
        document.getElementById("liveClock").textContent =
            now.toLocaleTimeString('en-IN', { hour:'2-digit', minute:'2-digit', second:'2-digit' });
    }
    setInterval(updateClock, 1000);
    updateClock();

    /* ── POLL every 3 seconds (catches same-tab updates) ── */
    setInterval(render, 3000);

    /* ── Cross-tab storage event (other tabs) ── */
    window.addEventListener("storage", function(e) {
        if (e.key === "mahalaxmi_kitchen_orders" || e.key === "mahalaxmi_new_order") {
            render();
            showToast("New order received!");
        }
    });

    /* ── INITIAL RENDER ── */
    render();
</script>

</body>
</html>
