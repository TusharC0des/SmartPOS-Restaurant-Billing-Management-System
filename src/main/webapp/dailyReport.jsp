<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daily Report - Mahalaxmi POS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%=path%>/css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

    <style>
        /* ── PAGE HEADER ── */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 12px;
        }
        .page-header h4 { font-size: 20px; font-weight: 700; color: #1f2a40; margin: 0; }
        .page-header small { color: #888; font-size: 12px; display: block; }

        /* ── DATE FILTER ── */
        .date-filter {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #fff;
            padding: 10px 16px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            flex-wrap: wrap;
        }
        .date-filter label { font-size: 12px; font-weight: 700; color: #888; margin: 0; }
        .date-filter input[type="date"] {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 6px 10px;
            font-size: 13px;
            font-family: 'Segoe UI', sans-serif;
            color: #1f2a40;
            background: #f4f6f9;
            outline: none;
        }
        .date-filter input[type="date"]:focus { border-color: #ff5c1c; }

        .quick-btns { display: flex; gap: 6px; }
        .quick-btn {
            font-size: 11px; font-weight: 700;
            padding: 5px 12px; border-radius: 20px;
            border: 1.5px solid #ddd;
            background: #f4f6f9; color: #666;
            cursor: pointer; transition: 0.2s;
            font-family: 'Segoe UI', sans-serif;
        }
        .quick-btn:hover, .quick-btn.active {
            border-color: #ff5c1c;
            background: #fff3ee;
            color: #ff5c1c;
        }

        .btn-apply {
            background: #ff5c1c; color: #fff;
            border: none; border-radius: 8px;
            padding: 7px 16px; font-size: 12px;
            font-weight: 700; cursor: pointer;
            transition: 0.2s; font-family: 'Segoe UI', sans-serif;
        }
        .btn-apply:hover { background: #d94c20; }

        /* ── STAT CARDS ── */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #fff;
            border-radius: 12px;
            padding: 18px 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .stat-icon {
            width: 44px; height: 44px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 18px; flex-shrink: 0;
        }
        .si-orange { background: #fff3ee; color: #ff5c1c; }
        .si-green  { background: #d4edda; color: #28a745; }
        .si-blue   { background: #d1ecf1; color: #17a2b8; }
        .si-purple { background: #e1bee7; color: #8e24aa; }

        .stat-val   { font-size: 22px; font-weight: 800; color: #1f2a40; line-height: 1; }
        .stat-label { font-size: 11px; color: #888; margin-top: 3px; }
        .stat-sub   { font-size: 11px; color: #28a745; font-weight: 600; margin-top: 2px; }

        /* ── CHARTS GRID ── */
        .charts-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 20px;
            margin-bottom: 24px;
        }
        .chart-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
        }
        .chart-title {
            font-size: 13px;
            font-weight: 700;
            color: #1f2a40;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
            border-bottom: 1px solid #f0f0f0;
            padding-bottom: 10px;
        }
        .chart-title i { color: #ff5c1c; }
        .chart-wrap { position: relative; height: 220px; }

        /* ── RECENT ORDERS TABLE ── */
        .table-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            overflow: hidden;
            margin-bottom: 24px;
        }
        .table-header {
            padding: 16px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f0f0f0;
        }
        .table-header h6 {
            font-size: 13px; font-weight: 700;
            color: #1f2a40; margin: 0;
            display: flex; align-items: center; gap: 8px;
        }
        .table-header h6 i { color: #ff5c1c; }

        .report-table { width: 100%; border-collapse: collapse; }
        .report-table th {
            background: #f4f6f9;
            padding: 10px 16px;
            font-size: 11px;
            font-weight: 700;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            text-align: left;
        }
        .report-table td {
            padding: 12px 16px;
            font-size: 13px;
            color: #1f2a40;
            border-bottom: 1px solid #f4f6f9;
        }
        .report-table tr:last-child td { border-bottom: none; }
        .report-table tr:hover td { background: #fafafa; }

        .status-pill {
            font-size: 10px; font-weight: 700;
            padding: 3px 10px; border-radius: 20px;
        }
        .pill-pending   { background: #fff3ee; color: #ff5c1c; }
        .pill-preparing { background: #fff8e1; color: #f59e0b; }
        .pill-ready     { background: #d1ecf1; color: #17a2b8; }
        .pill-completed { background: #d4edda; color: #28a745; }

        .pay-pill {
            font-size: 10px; font-weight: 700;
            padding: 3px 10px; border-radius: 20px;
        }
        .pay-cash { background: #d4edda; color: #28a745; }
        .pay-upi  { background: #e1bee7; color: #8e24aa; }
        .pay-card { background: #d1ecf1; color: #17a2b8; }

        .type-pill {
            font-size: 10px; font-weight: 700;
            padding: 3px 10px; border-radius: 20px;
        }
        .type-dine-in   { background: #fff3ee; color: #ff5c1c; }
        .type-takeaway  { background: #d1ecf1; color: #17a2b8; }
        .type-delivery  { background: #fff8e1; color: #f59e0b; }

        /* ── EMPTY / LOADING ── */
        .empty-report {
            text-align: center; padding: 40px;
            color: #bbb; font-size: 13px;
        }
        .empty-report i { font-size: 2rem; display: block; margin-bottom: 10px; }

        .loading-spinner {
            text-align: center; padding: 40px; color: #888;
        }

        /* ── EXPORT BTN ── */
        .btn-export {
            font-size: 12px; font-weight: 700;
            padding: 6px 14px; border-radius: 8px;
            border: 1.5px solid #ddd;
            background: #fff; color: #1f2a40;
            cursor: pointer; transition: 0.2s;
            font-family: 'Segoe UI', sans-serif;
            display: flex; align-items: center; gap: 6px;
        }
        .btn-export:hover { border-color: #ff5c1c; color: #ff5c1c; }

        @media (max-width: 1200px) {
            .stats-grid  { grid-template-columns: repeat(2, 1fr); }
            .charts-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 768px) {
            .stats-grid  { grid-template-columns: repeat(2, 1fr); }
            .charts-grid { grid-template-columns: 1fr; }
        }
    </style>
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
            <li class="nav-item active">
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

        <!-- PAGE HEADER -->
        <div class="page-header">
            <div>
                <h4><i class="fa-solid fa-chart-line me-2" style="color:#ff5c1c;"></i>Daily Report</h4>
                <small>Sales summary and analytics</small>
            </div>

            <!-- DATE FILTER -->
            <div class="date-filter">
                <div class="quick-btns">
                    <button class="quick-btn active" onclick="setQuick('today',   this)">Today</button>
                    <button class="quick-btn"        onclick="setQuick('week',    this)">7 Days</button>
                    <button class="quick-btn"        onclick="setQuick('month',   this)">30 Days</button>
                </div>
                <label>From</label>
                <input type="date" id="fromDate">
                <label>To</label>
                <input type="date" id="toDate">
                <button class="btn-apply" onclick="loadReport()">
                    <i class="fa-solid fa-magnifying-glass me-1"></i> Apply
                </button>
            </div>
        </div>

        <!-- STAT CARDS -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon si-orange"><i class="fa-solid fa-indian-rupee-sign"></i></div>
                <div>
                    <div class="stat-val" id="statRevenue">₹0</div>
                    <div class="stat-label">Total Revenue</div>
                    <div class="stat-sub" id="statRevenueNote">—</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-green"><i class="fa-solid fa-receipt"></i></div>
                <div>
                    <div class="stat-val" id="statOrders">0</div>
                    <div class="stat-label">Total Orders</div>
                    <div class="stat-sub" id="statCompleted">0 completed</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-blue"><i class="fa-solid fa-calculator"></i></div>
                <div>
                    <div class="stat-val" id="statAvg">₹0</div>
                    <div class="stat-label">Avg Order Value</div>
                    <div class="stat-sub">per order</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-purple"><i class="fa-solid fa-clock-rotate-left"></i></div>
                <div>
                    <div class="stat-val" id="statPending">0</div>
                    <div class="stat-label">Pending Orders</div>
                    <div class="stat-sub">not yet completed</div>
                </div>
            </div>
        </div>

        <!-- CHARTS -->
        <div class="charts-grid">

            <!-- Revenue Bar Chart -->
            <div class="chart-card">
                <div class="chart-title">
                    <i class="fa-solid fa-chart-bar"></i> Revenue Over Time
                </div>
                <div class="chart-wrap">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>

            <!-- Payment Method Pie -->
            <div class="chart-card">
                <div class="chart-title">
                    <i class="fa-solid fa-credit-card"></i> Payment Methods
                </div>
                <div class="chart-wrap">
                    <canvas id="paymentChart"></canvas>
                </div>
            </div>

            <!-- Order Type Pie -->
            <div class="chart-card">
                <div class="chart-title">
                    <i class="fa-solid fa-store"></i> Order Types
                </div>
                <div class="chart-wrap">
                    <canvas id="typeChart"></canvas>
                </div>
            </div>

        </div>

        <!-- RECENT ORDERS TABLE -->
        <div class="table-card">
            <div class="table-header">
                <h6><i class="fa-solid fa-list"></i> Recent Orders</h6>
                <button class="btn-export" onclick="exportCSV()">
                    <i class="fa-solid fa-download"></i> Export CSV
                </button>
            </div>
            <div id="tableBody">
                <div class="loading-spinner">
                    <i class="fa-solid fa-spinner fa-spin"></i> Loading...
                </div>
            </div>
        </div>

    </div>
</div>

<script>
    /* ── CHART INSTANCES ── */
    let revenueChart = null;
    let paymentChart = null;
    let typeChart    = null;

    /* ── CHART COLORS ── */
    const ORANGE  = '#ff5c1c';
    const ORANGE2 = 'rgba(255,92,28,0.15)';
    const PIE_COLORS = ['#ff5c1c','#1f2a40','#28a745','#17a2b8','#f59e0b','#8e24aa'];

    /* ── DATE HELPERS ── */
    function today()    { return new Date().toISOString().split('T')[0]; }
    function daysAgo(n) {
        const d = new Date();
        d.setDate(d.getDate() - n);
        return d.toISOString().split('T')[0];
    }

    function setQuick(range, btn) {
        document.querySelectorAll('.quick-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        if (range === 'today') {
            document.getElementById('fromDate').value = today();
            document.getElementById('toDate').value   = today();
        } else if (range === 'week') {
            document.getElementById('fromDate').value = daysAgo(6);
            document.getElementById('toDate').value   = today();
        } else if (range === 'month') {
            document.getElementById('fromDate').value = daysAgo(29);
            document.getElementById('toDate').value   = today();
        }
        loadReport();
    }

    /* ── LOAD REPORT ── */
    function loadReport() {
        const from = document.getElementById('fromDate').value || today();
        const to   = document.getElementById('toDate').value   || today();

        document.getElementById('tableBody').innerHTML =
            `<div class="loading-spinner"><i class="fa-solid fa-spinner fa-spin"></i> Loading...</div>`;

        fetch('<%=path%>/dailyReportServlet?from=' + from + '&to=' + to)
            .then(res => res.json())
            .then(data => {
                renderStats(data);
                renderRevenueChart(data);
                renderPaymentChart(data);
                renderTypeChart(data);
                renderTable(data.recentOrders || []);
            })
            .catch(err => {
                console.error(err);
                document.getElementById('tableBody').innerHTML =
                    `<div class="empty-report"><i class="fa-solid fa-triangle-exclamation"></i>Failed to load report.</div>`;
            });
    }

    /* ── STATS ── */
    function renderStats(data) {
        document.getElementById('statRevenue').textContent  = '₹' + (data.totalRevenue   || 0).toFixed(2);
        document.getElementById('statOrders').textContent   = data.totalOrders   || 0;
        document.getElementById('statAvg').textContent      = '₹' + (data.avgOrderValue  || 0).toFixed(2);
        document.getElementById('statPending').textContent  = data.pendingOrders || 0;
        document.getElementById('statCompleted').textContent = (data.completedOrders || 0) + ' completed';
        document.getElementById('statRevenueNote').textContent =
            (data.totalOrders || 0) + ' orders in period';
    }

    /* ── REVENUE BAR CHART ── */
    function renderRevenueChart(data) {
        const labels  = data.dailyLabels  || [];
        const revenue = data.dailyRevenue || [];

        if (revenueChart) revenueChart.destroy();

        const ctx = document.getElementById('revenueChart').getContext('2d');
        revenueChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels,
                datasets: [{
                    label: 'Revenue (₹)',
                    data: revenue,
                    backgroundColor: ORANGE,
                    borderRadius: 6,
                    borderSkipped: false,
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: ctx => '₹' + ctx.parsed.y.toFixed(2)
                        }
                    }
                },
                scales: {
                    x: { grid: { display: false }, ticks: { font: { size: 11 } } },
                    y: {
                        grid: { color: '#f0f0f0' },
                        ticks: {
                            font: { size: 11 },
                            callback: val => '₹' + val
                        }
                    }
                }
            }
        });
    }

    /* ── PAYMENT PIE ── */
    function renderPaymentChart(data) {
        const labels = (data.paymentLabels || []).map(l => l ? l.toUpperCase() : 'UNKNOWN');
        const counts = data.paymentCounts  || [];

        if (paymentChart) paymentChart.destroy();

        const ctx = document.getElementById('paymentChart').getContext('2d');
        paymentChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels,
                datasets: [{
                    data: counts,
                    backgroundColor: PIE_COLORS,
                    borderWidth: 2,
                    borderColor: '#fff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: { font: { size: 11 }, padding: 10 }
                    }
                },
                cutout: '60%'
            }
        });
    }

    /* ── ORDER TYPE PIE ── */
    function renderTypeChart(data) {
        const labels = (data.typeLabels || []).map(l => l ? l.charAt(0).toUpperCase() + l.slice(1) : 'Unknown');
        const counts = data.typeCounts  || [];

        if (typeChart) typeChart.destroy();

        const ctx = document.getElementById('typeChart').getContext('2d');
        typeChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels,
                datasets: [{
                    data: counts,
                    backgroundColor: ['#ff5c1c','#1f2a40','#28a745'],
                    borderWidth: 2,
                    borderColor: '#fff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: { font: { size: 11 }, padding: 10 }
                    }
                },
                cutout: '60%'
            }
        });
    }

    /* ── RECENT ORDERS TABLE ── */
    function renderTable(orders) {
        const body = document.getElementById('tableBody');
        if (!orders || orders.length === 0) {
            body.innerHTML = `
                <div class="empty-report">
                    <i class="fa-solid fa-receipt"></i>
                    No orders found for this period.
                </div>`;
            return;
        }

        let html = `
            <table class="report-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Date & Time</th>
                        <th>Type</th>
                        <th>Payment</th>
                        <th>Amount</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>`;

        orders.forEach(o => {
            const statusClass = 'pill-' + (o.status || 'pending').toLowerCase().replace(' ','');
            const payClass    = 'pay-'  + (o.paymentMethod || 'cash').toLowerCase();
            const typeClass   = 'type-' + (o.orderType     || 'dine-in').toLowerCase().replace(' ','-');
            const typeLabel   = o.orderType
                ? o.orderType.charAt(0).toUpperCase() + o.orderType.slice(1)
                : '—';
            const date = o.orderDate ? o.orderDate.replace('T', ' ').substring(0, 16) : '—';

            html += `
                <tr>
                    <td><strong>#ORD-${String(o.id).padStart(4,'0')}</strong></td>
                    <td style="color:#888; font-size:12px;">${date}</td>
                    <td><span class="type-pill ${typeClass}">${typeLabel}</span></td>
                    <td><span class="pay-pill  ${payClass}">${(o.paymentMethod||'—').toUpperCase()}</span></td>
                    <td><strong>₹${(o.totalAmount||0).toFixed(2)}</strong></td>
                    <td><span class="status-pill ${statusClass}">${(o.status||'pending').toUpperCase()}</span></td>
                </tr>`;
        });

        html += `</tbody></table>`;
        body.innerHTML = html;
    }

    /* ── EXPORT CSV ── */
    function exportCSV() {
        const from = document.getElementById('fromDate').value;
        const to   = document.getElementById('toDate').value;

        fetch('<%=path%>/dailyReportServlet?from=' + from + '&to=' + to)
            .then(res => res.json())
            .then(data => {
                const orders = data.recentOrders || [];
                if (orders.length === 0) { alert("No data to export."); return; }

                let csv = "Order ID,Date,Type,Payment,Amount,Status\n";
                orders.forEach(o => {
                    csv += `#ORD-${String(o.id).padStart(4,'0')},`;
                    csv += `"${(o.orderDate||'').substring(0,16)}",`;
                    csv += `${o.orderType||''},`;
                    csv += `${o.paymentMethod||''},`;
                    csv += `${(o.totalAmount||0).toFixed(2)},`;
                    csv += `${o.status||''}\n`;
                });

                const blob = new Blob([csv], { type: 'text/csv' });
                const url  = URL.createObjectURL(blob);
                const a    = document.createElement('a');
                a.href     = url;
                a.download = 'mahalaxmi-report-' + from + '-to-' + to + '.csv';
                a.click();
                URL.revokeObjectURL(url);
            });
    }

    /* ── INIT ── */
    // Set default dates to today
    document.getElementById('fromDate').value = today();
    document.getElementById('toDate').value   = today();
    loadReport();
</script>

</body>
</html>
