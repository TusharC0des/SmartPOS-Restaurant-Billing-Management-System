<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Members - Mahalaxmi POS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%=path%>/css/style.css">

    <style>
        .page-header {
            display: flex; justify-content: space-between;
            align-items: center; margin-bottom: 24px;
            flex-wrap: wrap; gap: 12px;
        }
        .page-header h4 { font-size: 20px; font-weight: 700; color: #1f2a40; margin: 0; }
        .page-header small { color: #888; font-size: 12px; display: block; }

        .stats-row {
            display: grid; grid-template-columns: repeat(4, 1fr);
            gap: 16px; margin-bottom: 24px;
        }
        .stat-card {
            background: #fff; border-radius: 12px; padding: 16px 18px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            display: flex; align-items: center; gap: 14px;
        }
        .stat-icon {
            width: 42px; height: 42px; border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 17px; flex-shrink: 0;
        }
        .si-orange { background: #fff3ee; color: #ff5c1c; }
        .si-green  { background: #d4edda; color: #28a745; }
        .si-red    { background: #fde8e8; color: #dc3545; }
        .si-blue   { background: #d1ecf1; color: #17a2b8; }
        .stat-val   { font-size: 20px; font-weight: 800; color: #1f2a40; line-height: 1; }
        .stat-label { font-size: 11px; color: #888; margin-top: 3px; }

        .toolbar {
            display: flex; justify-content: space-between;
            align-items: center; margin-bottom: 16px;
            flex-wrap: wrap; gap: 10px;
        }
        .search-input {
            padding: 8px 16px; border: 1px solid #ddd;
            border-radius: 20px; font-size: 13px;
            font-family: 'Segoe UI', sans-serif; outline: none;
            background: #fff; width: 240px; transition: 0.2s;
        }
        .search-input:focus { border-color: #ff5c1c; }

        .filter-btns { display: flex; gap: 6px; }
        .filter-btn {
            font-size: 11px; font-weight: 700; padding: 6px 14px;
            border-radius: 20px; border: 1.5px solid #ddd;
            background: #f4f6f9; color: #666; cursor: pointer;
            transition: 0.2s; font-family: 'Segoe UI', sans-serif;
        }
        .filter-btn:hover, .filter-btn.active {
            border-color: #ff5c1c; background: #fff3ee; color: #ff5c1c;
        }

        .btn-add-staff {
            background: #ff5c1c; color: #fff; border: none;
            border-radius: 8px; padding: 9px 18px; font-size: 13px;
            font-weight: 700; cursor: pointer; font-family: 'Segoe UI', sans-serif;
            transition: 0.2s; display: flex; align-items: center; gap: 7px;
        }
        .btn-add-staff:hover { background: #d94c20; }

        .staff-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px;
        }

        .staff-card {
            background: #fff; border-radius: 12px; padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            transition: transform 0.2s, box-shadow 0.2s;
            animation: fadeUp 0.3s ease both;
        }
        @keyframes fadeUp {
            from { opacity:0; transform:translateY(8px); }
            to   { opacity:1; transform:translateY(0); }
        }
        .staff-card:hover { transform: translateY(-3px); box-shadow: 0 8px 20px rgba(0,0,0,0.1); }

        .staff-card-top {
            display: flex; align-items: center; gap: 14px;
            margin-bottom: 14px; padding-bottom: 14px;
            border-bottom: 1px solid #f4f6f9;
        }

        .staff-avatar {
            width: 52px; height: 52px; border-radius: 50%;
            background: #fff3ee; border: 2px solid #ff5c1c;
            display: flex; align-items: center; justify-content: center;
            font-size: 18px; font-weight: 800; color: #ff5c1c;
            flex-shrink: 0; text-transform: uppercase;
        }
        .staff-photo {
            width: 52px; height: 52px; border-radius: 50%;
            object-fit: cover; border: 2px solid #ff5c1c; flex-shrink: 0;
        }

        .staff-name { font-size: 14px; font-weight: 700; color: #1f2a40; }
        .staff-role {
            font-size: 11px; font-weight: 700; color: #888;
            margin-top: 2px; text-transform: uppercase; letter-spacing: 0.5px;
        }

        .status-badge {
            font-size: 10px; font-weight: 700; padding: 3px 10px;
            border-radius: 20px; margin-left: auto; flex-shrink: 0;
        }
        .badge-active   { background: #d4edda; color: #28a745; }
        .badge-inactive { background: #fde8e8; color: #dc3545; }

        .staff-details { margin-bottom: 14px; }
        .detail-row {
            display: flex; align-items: center; gap: 8px;
            font-size: 12px; color: #555; margin-bottom: 6px;
        }
        .detail-row i { color: #ff5c1c; font-size: 11px; width: 14px; text-align: center; }
        .detail-row strong { color: #1f2a40; }

        .staff-card-actions {
            display: flex; gap: 8px; padding-top: 12px; border-top: 1px solid #f4f6f9;
        }
        .btn-edit-staff {
            flex: 1; padding: 8px; border: 1.5px solid #ddd; border-radius: 8px;
            background: #fff; cursor: pointer; font-size: 12px; font-weight: 600;
            color: #1f2a40; font-family: 'Segoe UI', sans-serif; transition: 0.2s;
            display: flex; align-items: center; justify-content: center; gap: 6px;
        }
        .btn-edit-staff:hover { border-color: #ff5c1c; color: #ff5c1c; background: #fff3ee; }

        .btn-del-staff {
            flex: 1; padding: 8px; border: 1.5px solid #ddd; border-radius: 8px;
            background: #fff; cursor: pointer; font-size: 12px; font-weight: 600;
            color: #888; font-family: 'Segoe UI', sans-serif; transition: 0.2s;
            display: flex; align-items: center; justify-content: center; gap: 6px;
        }
        .btn-del-staff:hover { border-color: #dc3545; color: #dc3545; background: #fff5f5; }

        .empty-staff {
            grid-column: 1 / -1; text-align: center; padding: 60px 20px; color: #bbb;
        }
        .empty-staff i { font-size: 2.5rem; display: block; margin-bottom: 12px; }

        .modal-overlay {
            position: fixed; inset: 0; background: rgba(31,42,64,0.65);
            z-index: 9998; display: none; align-items: center; justify-content: center;
        }
        .modal-overlay.show { display: flex; }

        .modal-box {
            background: #fff; border-radius: 16px; padding: 28px;
            width: 480px; max-width: 95vw; animation: popIn 0.25s ease both;
            max-height: 90vh; overflow-y: auto;
        }
        @keyframes popIn {
            from { opacity:0; transform:scale(0.85); }
            to   { opacity:1; transform:scale(1); }
        }
        .modal-title {
            font-size: 15px; font-weight: 700; color: #1f2a40; margin-bottom: 20px;
            display: flex; align-items: center; justify-content: space-between;
        }
        .modal-title i { color: #ff5c1c; margin-right: 8px; }
        .modal-close {
            background: none; border: none; font-size: 18px; color: #888; cursor: pointer; padding: 0;
        }
        .modal-close:hover { color: #dc3545; }

        .form-label-custom {
            font-size: 11px; font-weight: 700; color: #888;
            letter-spacing: 0.8px; text-transform: uppercase; display: block; margin-bottom: 5px;
        }
        .input-custom {
            width: 100%; padding: 10px 14px; border: 1px solid #ddd; border-radius: 8px;
            font-family: 'Segoe UI', sans-serif; font-size: 13px; background: #f4f6f9;
            color: #1f2a40; transition: border-color 0.2s; outline: none; margin-bottom: 14px;
        }
        .input-custom:focus { border-color: #ff5c1c; background: #fff; }
        select.input-custom { cursor: pointer; }

        /* ── PHOTO UPLOAD ── */
        .photo-upload-area {
            border: 2px dashed #ddd; border-radius: 10px; padding: 16px;
            text-align: center; cursor: pointer; background: #f4f6f9;
            position: relative; margin-bottom: 14px; transition: 0.2s;
        }
        .photo-upload-area:hover { border-color: #ff5c1c; background: #fff3ee; }
        .photo-upload-area.has-photo { border-color: #28a745; background: #f0fdf4; }
        .photo-upload-area input[type="file"] {
            position: absolute; inset: 0; opacity: 0; cursor: pointer; width: 100%; height: 100%;
        }
        .photo-preview-wrap {
            display: flex; align-items: center; justify-content: center;
            flex-direction: column; gap: 6px;
        }
        #photoPreviewImg {
            width: 72px; height: 72px; border-radius: 50%;
            object-fit: cover; border: 2px solid #ff5c1c; display: none;
        }
        .upload-placeholder i  { font-size: 22px; color: #aaa; display: block; margin-bottom: 4px; }
        .upload-placeholder p  { font-size: 12px; color: #888; margin: 0; }
        #photoFileName { font-size: 11px; color: #28a745; font-weight: 600; margin-top: 4px; }

        .modal-actions { display: flex; gap: 10px; margin-top: 4px; }
        .btn-modal-cancel {
            flex: 1; padding: 11px; border: 1.5px solid #ddd; border-radius: 8px;
            background: #fff; cursor: pointer; font-size: 13px; font-weight: 600;
            color: #888; font-family: 'Segoe UI', sans-serif; transition: 0.2s;
        }
        .btn-modal-cancel:hover { border-color: #888; }
        .btn-modal-save {
            flex: 2; padding: 11px; background: #ff5c1c; color: #fff;
            border: none; border-radius: 8px; cursor: pointer; font-size: 13px;
            font-weight: 700; font-family: 'Segoe UI', sans-serif; transition: 0.2s;
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }
        .btn-modal-save:hover { background: #d94c20; }

        .confirm-box {
            background: #fff; border-radius: 14px; padding: 32px 28px;
            text-align: center; max-width: 320px; width: 90%;
            animation: popIn 0.25s ease both;
        }
        .confirm-box .warn-icon { font-size: 2rem; color: #dc3545; margin-bottom: 12px; display: block; }
        .confirm-box h5 { font-size: 16px; font-weight: 700; color: #1f2a40; margin-bottom: 6px; }
        .confirm-box p  { font-size: 13px; color: #888; margin-bottom: 20px; }
        .confirm-actions { display: flex; gap: 10px; }
        .btn-confirm-no {
            flex: 1; padding: 10px; border: 1.5px solid #ddd; border-radius: 8px;
            background: #fff; cursor: pointer; font-size: 13px; font-weight: 600;
            color: #888; font-family: 'Segoe UI', sans-serif;
        }
        .btn-confirm-yes {
            flex: 1; padding: 10px; background: #dc3545; color: #fff;
            border: none; border-radius: 8px; cursor: pointer;
            font-size: 13px; font-weight: 700; font-family: 'Segoe UI', sans-serif;
        }
        .btn-confirm-yes:hover { background: #c82333; }

        .toast-msg {
            position: fixed; bottom: 28px; right: 28px; background: #1f2a40; color: #fff;
            padding: 12px 20px; border-radius: 10px; font-size: 13px; font-weight: 600;
            display: flex; align-items: center; gap: 10px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.2); z-index: 9999;
            transform: translateY(80px); opacity: 0; transition: all 0.3s ease;
        }
        .toast-msg.show { transform: translateY(0); opacity: 1; }

        @media (max-width: 1100px) {
            .staff-grid { grid-template-columns: repeat(2,1fr); }
            .stats-row  { grid-template-columns: repeat(2,1fr); }
        }
        @media (max-width: 650px) { .staff-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- TOAST -->
<div class="toast-msg" id="toastMsg">
    <i id="toastIcon" class="fa-solid fa-circle-check"></i>
    <span id="toastText">Done!</span>
</div>

<!-- ADD / EDIT MODAL -->
<div class="modal-overlay" id="formModal">
    <div class="modal-box">
        <div class="modal-title">
            <span>
                <i class="fa-solid fa-user-plus" id="modalIcon"></i>
                <span id="modalTitle">Add Staff Member</span>
            </span>
            <button class="modal-close" onclick="closeModal()">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <input type="hidden" id="editId">
        <input type="hidden" id="existingPhoto">

        <!-- PHOTO UPLOAD -->
        <label class="form-label-custom">Staff Photo</label>
        <div class="photo-upload-area" id="photoUploadArea">
            <input type="file" id="photoFile" accept="image/*" onchange="previewPhoto(this)">
            <div class="photo-preview-wrap">
                <img id="photoPreviewImg" src="" alt="Preview">
                <div class="upload-placeholder" id="uploadPlaceholder">
                    <i class="fa-solid fa-camera"></i>
                    <p>Click to upload photo</p>
                </div>
                <span id="photoFileName"></span>
            </div>
        </div>

        <div class="row g-2">
            <div class="col-8">
                <label class="form-label-custom">Full Name</label>
                <input type="text" id="staffName" class="input-custom" placeholder="e.g. Rahul Patil">
            </div>
            <div class="col-4">
                <label class="form-label-custom">Status</label>
                <select id="staffStatus" class="input-custom">
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select>
            </div>
        </div>

        <div class="row g-2">
            <div class="col-6">
                <label class="form-label-custom">Role</label>
                <select id="staffRole" class="input-custom">
                    <option value="">Select role</option>
                    <option value="Manager">Manager</option>
                    <option value="Chef">Chef</option>
                    <option value="Cashier">Cashier</option>
                    <option value="Waiter">Waiter</option>
                    <option value="Delivery">Delivery</option>
                    <option value="Helper">Helper</option>
                    <option value="Cleaner">Cleaner</option>
                </select>
            </div>
            <div class="col-6">
                <label class="form-label-custom">Phone</label>
                <input type="tel" id="staffPhone" class="input-custom" placeholder="e.g. 9876543210">
            </div>
        </div>

        <div class="row g-2">
            <div class="col-6">
                <label class="form-label-custom">Salary (₹/month)</label>
                <input type="number" id="staffSalary" class="input-custom" placeholder="e.g. 12000">
            </div>
            <div class="col-6">
                <label class="form-label-custom">Join Date</label>
                <input type="date" id="staffJoinDate" class="input-custom">
            </div>
        </div>

        <div class="modal-actions">
            <button class="btn-modal-cancel" onclick="closeModal()">Cancel</button>
            <button class="btn-modal-save" id="saveBtn" onclick="saveStaff()">
                <i class="fa-solid fa-floppy-disk"></i> Save Staff
            </button>
        </div>
    </div>
</div>

<!-- DELETE CONFIRM MODAL -->
<div class="modal-overlay" id="confirmModal">
    <div class="confirm-box">
        <i class="warn-icon fa-solid fa-trash-can"></i>
        <h5>Remove Staff Member?</h5>
        <p id="confirmText">This action cannot be undone.</p>
        <div class="confirm-actions">
            <button class="btn-confirm-no"  onclick="closeConfirm()">Cancel</button>
            <button class="btn-confirm-yes" onclick="confirmDelete()">Delete</button>
        </div>
    </div>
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
            <li class="nav-item active">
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

    <!-- MAIN -->
    <div class="main-content">

        <div class="page-header">
            <div>
                <h4><i class="fa-solid fa-users me-2" style="color:#ff5c1c;"></i>Staff Members</h4>
                <small>Manage your team</small>
            </div>
            <button class="btn-add-staff" onclick="openAddModal()">
                <i class="fa-solid fa-plus"></i> Add Staff
            </button>
        </div>

        <!-- STATS -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon si-orange"><i class="fa-solid fa-users"></i></div>
                <div>
                    <div class="stat-val" id="statTotal">0</div>
                    <div class="stat-label">Total Staff</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-green"><i class="fa-solid fa-user-check"></i></div>
                <div>
                    <div class="stat-val" id="statActive">0</div>
                    <div class="stat-label">Active</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-red"><i class="fa-solid fa-user-xmark"></i></div>
                <div>
                    <div class="stat-val" id="statInactive">0</div>
                    <div class="stat-label">Inactive</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon si-blue"><i class="fa-solid fa-indian-rupee-sign"></i></div>
                <div>
                    <div class="stat-val" id="statPayroll">₹0</div>
                    <div class="stat-label">Monthly Payroll</div>
                </div>
            </div>
        </div>

        <!-- TOOLBAR -->
        <div class="toolbar">
            <div class="d-flex align-items-center gap-3 flex-wrap">
                <input type="text" class="search-input" id="searchInput"
                       placeholder="Search staff..." oninput="filterStaff()">
                <div class="filter-btns">
                    <button class="filter-btn active" data-filter="all"      onclick="setFilter(this)">All</button>
                    <button class="filter-btn"         data-filter="active"   onclick="setFilter(this)">Active</button>
                    <button class="filter-btn"         data-filter="inactive" onclick="setFilter(this)">Inactive</button>
                </div>
            </div>
        </div>

        <!-- STAFF GRID -->
        <div class="staff-grid" id="staffGrid">
            <div class="empty-staff">
                <i class="fa-solid fa-spinner fa-spin"></i>
                <p>Loading staff...</p>
            </div>
        </div>

    </div>
</div>

<script>
    let allStaff     = [];
    let activeFilter = 'all';
    let deleteTarget = null;

    /* ── LOAD ── */
    function loadStaff() {
        fetch('<%=path%>/staffServlet')
            .then(res => res.json())
            .then(data => {
                allStaff = data;
                updateStats(data);
                renderGrid(data);
            })
            .catch(() => {
                document.getElementById('staffGrid').innerHTML =
                    `<div class="empty-staff">
                        <i class="fa-solid fa-triangle-exclamation"></i>
                        <p>Failed to load staff.</p>
                    </div>`;
            });
    }

    /* ── STATS ── */
    function updateStats(data) {
        const active  = data.filter(s => s.status === 'active');
        const inactive = data.filter(s => s.status === 'inactive');
        const payroll  = active.reduce((sum, s) => sum + (s.salary || 0), 0);
        document.getElementById('statTotal').textContent    = data.length;
        document.getElementById('statActive').textContent   = active.length;
        document.getElementById('statInactive').textContent = inactive.length;
        document.getElementById('statPayroll').textContent  = '₹' + payroll.toLocaleString('en-IN');
    }

    /* ── RENDER GRID ── */
    function renderGrid(data) {
        const grid = document.getElementById('staffGrid');
        if (data.length === 0) {
            grid.innerHTML = `<div class="empty-staff">
                <i class="fa-solid fa-users"></i><p>No staff members found.</p></div>`;
            return;
        }

        grid.innerHTML = data.map((s, idx) => {
            const initials   = s.name ? s.name.split(' ').map(w => w[0]).join('').substring(0,2) : '?';
            const badgeClass = s.status === 'active' ? 'badge-active' : 'badge-inactive';
            const badgeLabel = s.status === 'active' ? 'Active' : 'Inactive';
            const joinDisplay = s.joinDate
                ? new Date(s.joinDate).toLocaleDateString('en-IN', {day:'2-digit',month:'short',year:'numeric'})
                : '—';

            // Show photo if exists, else initials avatar
            const avatarHtml = (s.photo && s.photo !== 'default-staff.jpg')
                ? `<img class="staff-photo"
                        src="<%=path%>/img/${s.photo}"
                        onerror="this.outerHTML='<div class=\\'staff-avatar\\'>${initials}</div>'"
                        alt="${s.name}">`
                : `<div class="staff-avatar">${initials}</div>`;

            return `
            <div class="staff-card" style="animation-delay:${idx*0.05}s" id="scard-${s.id}">
                <div class="staff-card-top">
                    ${avatarHtml}
                    <div>
                        <div class="staff-name">${s.name}</div>
                        <div class="staff-role">${s.role || '—'}</div>
                    </div>
                    <span class="status-badge ${badgeClass}">${badgeLabel}</span>
                </div>
                <div class="staff-details">
                    <div class="detail-row">
                        <i class="fa-solid fa-phone"></i>
                        <span>${s.phone || '—'}</span>
                    </div>
                    <div class="detail-row">
                        <i class="fa-solid fa-indian-rupee-sign"></i>
                        <span>₹${(s.salary||0).toLocaleString('en-IN')} / month</span>
                    </div>
                    <div class="detail-row">
                        <i class="fa-solid fa-calendar-days"></i>
                        <span>Joined: <strong>${joinDisplay}</strong></span>
                    </div>
                </div>
                <div class="staff-card-actions">
                    <button class="btn-edit-staff" onclick='openEditModal(${JSON.stringify(s)})'>
                        <i class="fa-solid fa-pen"></i> Edit
                    </button>
                    <button class="btn-del-staff" onclick="askDelete(${s.id},'${s.name.replace(/'/g,"\\'")}')">
                        <i class="fa-solid fa-trash"></i> Remove
                    </button>
                </div>
            </div>`;
        }).join('');
    }

    /* ── FILTER & SEARCH ── */
    function setFilter(btn) {
        document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        activeFilter = btn.dataset.filter;
        filterStaff();
    }

    function filterStaff() {
        const q = document.getElementById('searchInput').value.toLowerCase();
        let filtered = allStaff;
        if (activeFilter !== 'all') filtered = filtered.filter(s => s.status === activeFilter);
        if (q) filtered = filtered.filter(s =>
            s.name.toLowerCase().includes(q) ||
            (s.role||'').toLowerCase().includes(q) ||
            (s.phone||'').includes(q)
        );
        renderGrid(filtered);
    }

    /* ── PHOTO PREVIEW ── */
    function previewPhoto(input) {
        const file = input.files[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = e => {
            const img = document.getElementById('photoPreviewImg');
            img.src = e.target.result;
            img.style.display = 'block';
            document.getElementById('uploadPlaceholder').style.display = 'none';
            document.getElementById('photoFileName').textContent = file.name;
            document.getElementById('photoUploadArea').classList.add('has-photo');
        };
        reader.readAsDataURL(file);
    }

    function resetPhotoUpload() {
        document.getElementById('photoFile').value            = '';
        document.getElementById('existingPhoto').value        = '';
        document.getElementById('photoPreviewImg').style.display   = 'none';
        document.getElementById('photoPreviewImg').src        = '';
        document.getElementById('uploadPlaceholder').style.display = 'block';
        document.getElementById('photoFileName').textContent  = '';
        document.getElementById('photoUploadArea').classList.remove('has-photo');
    }

    /* ── MODAL: ADD ── */
    function openAddModal() {
        document.getElementById('editId').value        = '';
        document.getElementById('staffName').value     = '';
        document.getElementById('staffRole').value     = '';
        document.getElementById('staffPhone').value    = '';
        document.getElementById('staffSalary').value   = '';
        document.getElementById('staffJoinDate').value = '';
        document.getElementById('staffStatus').value   = 'active';
        resetPhotoUpload();

        document.getElementById('modalTitle').textContent = 'Add Staff Member';
        document.getElementById('modalIcon').className    = 'fa-solid fa-user-plus';
        document.getElementById('saveBtn').innerHTML      =
            `<i class="fa-solid fa-floppy-disk"></i> Save Staff`;
        document.getElementById('formModal').classList.add('show');
    }

    /* ── MODAL: EDIT ── */
    function openEditModal(s) {
        document.getElementById('editId').value        = s.id;
        document.getElementById('staffName').value     = s.name   || '';
        document.getElementById('staffRole').value     = s.role   || '';
        document.getElementById('staffPhone').value    = s.phone  || '';
        document.getElementById('staffSalary').value   = s.salary || '';
        document.getElementById('staffJoinDate').value = s.joinDate ? s.joinDate.substring(0,10) : '';
        document.getElementById('staffStatus').value   = s.status || 'active';
        document.getElementById('existingPhoto').value = s.photo  || '';

        // Load existing photo preview
        resetPhotoUpload();
        if (s.photo && s.photo !== 'default-staff.jpg') {
            const img = document.getElementById('photoPreviewImg');
            img.src = '<%=path%>/img/' + s.photo;
            img.style.display = 'block';
            document.getElementById('uploadPlaceholder').style.display = 'none';
            document.getElementById('photoFileName').textContent = s.photo;
            document.getElementById('photoUploadArea').classList.add('has-photo');
            document.getElementById('existingPhoto').value = s.photo;
        }

        document.getElementById('modalTitle').textContent = 'Edit Staff Member';
        document.getElementById('modalIcon').className    = 'fa-solid fa-pen';
        document.getElementById('saveBtn').innerHTML      =
            `<i class="fa-solid fa-floppy-disk"></i> Update Staff`;
        document.getElementById('formModal').classList.add('show');
    }

    function closeModal() {
        document.getElementById('formModal').classList.remove('show');
    }

    /* ── SAVE (FormData for photo upload) ── */
    function saveStaff() {
        const name     = document.getElementById('staffName').value.trim();
        const role     = document.getElementById('staffRole').value;
        const phone    = document.getElementById('staffPhone').value.trim();
        const salary   = document.getElementById('staffSalary').value || '0';
        const joinDate = document.getElementById('staffJoinDate').value;
        const status   = document.getElementById('staffStatus').value;
        const editId   = document.getElementById('editId').value;
        const existing = document.getElementById('existingPhoto').value;
        const photo    = document.getElementById('photoFile').files[0];

        if (!name || !role || !phone) {
            showToast('Name, role and phone are required.', 'error');
            return;
        }

        const formData = new FormData();
        formData.append('action',        editId ? 'edit' : 'add');
        formData.append('name',          name);
        formData.append('role',          role);
        formData.append('phone',         phone);
        formData.append('salary',        salary);
        formData.append('joinDate',      joinDate || new Date().toISOString().split('T')[0]);
        formData.append('status',        status);
        formData.append('existingPhoto', existing);
        if (editId) formData.append('id', editId);
        if (photo)  formData.append('photoFile', photo);

        const btn = document.getElementById('saveBtn');
        btn.disabled = true;
        btn.innerHTML = `<i class="fa-solid fa-spinner fa-spin"></i> Saving...`;

        fetch('<%=path%>/staffServlet', { method: 'POST', body: formData })
            .then(res => res.json())
            .then(data => {
                btn.disabled = false;
                btn.innerHTML = `<i class="fa-solid fa-floppy-disk"></i> ${editId ? 'Update' : 'Save'} Staff`;
                if (data.success) {
                    showToast(data.message, 'success');
                    closeModal();
                    loadStaff();
                } else {
                    showToast(data.message || 'Something went wrong.', 'error');
                }
            })
            .catch(() => {
                btn.disabled = false;
                btn.innerHTML = `<i class="fa-solid fa-floppy-disk"></i> Save Staff`;
                showToast('Network error. Try again.', 'error');
            });
    }

    /* ── DELETE ── */
    function askDelete(id, name) {
        deleteTarget = id;
        document.getElementById('confirmText').textContent = '"' + name + '" will be permanently removed.';
        document.getElementById('confirmModal').classList.add('show');
    }

    function closeConfirm() {
        deleteTarget = null;
        document.getElementById('confirmModal').classList.remove('show');
    }

    function confirmDelete() {
        if (!deleteTarget) return;
        fetch('<%=path%>/staffServlet', {
            method:  'DELETE',
            headers: { 'Content-Type': 'application/json' },
            body:    JSON.stringify({ id: deleteTarget })
        })
            .then(res => res.json())
            .then(data => {
                closeConfirm();
                if (data.success) {
                    showToast('Staff member removed.', 'success');
                    loadStaff();
                } else {
                    showToast(data.message || 'Delete failed.', 'error');
                }
            })
            .catch(() => { closeConfirm(); showToast('Network error.', 'error'); });
    }

    /* ── TOAST ── */
    function showToast(msg, type) {
        const t    = document.getElementById('toastMsg');
        const icon = document.getElementById('toastIcon');
        document.getElementById('toastText').textContent = msg;
        icon.className  = type === 'error' ? 'fa-solid fa-circle-exclamation' : 'fa-solid fa-circle-check';
        icon.style.color = type === 'error' ? '#dc3545' : '#28a745';
        t.classList.add('show');
        setTimeout(() => t.classList.remove('show'), 3000);
    }

    /* ── INIT ── */
    loadStaff();
</script>

</body>
</html>
