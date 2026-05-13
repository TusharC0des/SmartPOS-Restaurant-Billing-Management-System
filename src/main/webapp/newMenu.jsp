<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Menu - Mahalaxmi POS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%=path%>/css/style.css">

    <style>
        /* ── PAGE HEADER ── */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }
        .page-header h4 { font-size: 20px; font-weight: 700; color: #1f2a40; margin: 0; }
        .page-header small { color: #888; font-size: 12px; display: block; }

        /* ── LAYOUT ── */
        .menu-layout {
            display: grid;
            grid-template-columns: 400px 1fr;
            gap: 24px;
            align-items: start;
        }

        /* ── FORM CARD ── */
        .form-card {
            background: #fff;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            position: sticky;
            top: 24px;
        }
        .form-card-title {
            font-size: 14px;
            font-weight: 700;
            color: #1f2a40;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
            border-bottom: 1px solid #f0f0f0;
            padding-bottom: 12px;
        }
        .form-card-title i { color: #ff5c1c; }

        /* ── INPUTS ── */
        .form-label-custom {
            font-size: 11px;
            font-weight: 700;
            color: #888;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            display: block;
            margin-bottom: 6px;
        }
        .input-custom {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-family: 'Segoe UI', sans-serif;
            font-size: 13px;
            background: #f4f6f9;
            color: #1f2a40;
            transition: border-color 0.2s;
            outline: none;
            margin-bottom: 14px;
        }
        .input-custom:focus { border-color: #ff5c1c; background: #fff; }

        select.input-custom { cursor: pointer; }

        /* ── IMAGE UPLOAD ── */
        .upload-area {
            border: 2px dashed #ddd;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            transition: 0.2s;
            background: #f4f6f9;
            margin-bottom: 14px;
            position: relative;
        }
        .upload-area:hover { border-color: #ff5c1c; background: #fff3ee; }
        .upload-area.has-image { border-color: #28a745; background: #f0fdf4; }
        .upload-area input[type="file"] {
            position: absolute; inset: 0;
            opacity: 0; cursor: pointer; width: 100%; height: 100%;
        }
        .upload-area i { font-size: 24px; color: #aaa; margin-bottom: 8px; display: block; }
        .upload-area p { font-size: 12px; color: #888; margin: 0; }
        .upload-area .file-name { font-size: 12px; color: #28a745; font-weight: 600; margin-top: 6px; }

        #imgPreview {
            width: 100%; height: 120px;
            object-fit: cover;
            border-radius: 8px;
            display: none;
            margin-bottom: 8px;
        }

        /* ── FORM BUTTONS ── */
        .btn-submit {
            width: 100%;
            padding: 12px;
            background: #ff5c1c;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-submit:hover { background: #d94c20; }

        .btn-cancel {
            width: 100%;
            padding: 10px;
            background: #f4f6f9;
            color: #888;
            border: 1.5px solid #ddd;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            font-family: 'Segoe UI', sans-serif;
            margin-top: 8px;
            display: none;
        }
        .btn-cancel:hover { border-color: #dc3545; color: #dc3545; }

        .edit-mode-banner {
            background: #fff3ee;
            border: 1.5px solid #ff5c1c;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 12px;
            font-weight: 600;
            color: #ff5c1c;
            margin-bottom: 16px;
            display: none;
            align-items: center;
            gap: 8px;
        }

        /* ── MENU LIST CARD ── */
        .list-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        .list-header {
            padding: 16px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f0f0f0;
        }
        .list-header h6 {
            font-size: 14px;
            font-weight: 700;
            color: #1f2a40;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .list-header h6 i { color: #ff5c1c; }

        .search-input {
            padding: 7px 14px;
            border: 1px solid #ddd;
            border-radius: 20px;
            font-size: 12px;
            font-family: 'Segoe UI', sans-serif;
            outline: none;
            background: #f4f6f9;
            width: 200px;
            transition: 0.2s;
        }
        .search-input:focus { border-color: #ff5c1c; background: #fff; }

        /* ── MENU ITEM ROW ── */
        .menu-item-row {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 12px 20px;
            border-bottom: 1px solid #f4f6f9;
            transition: background 0.15s;
        }
        .menu-item-row:last-child { border-bottom: none; }
        .menu-item-row:hover { background: #fafafa; }

        .item-thumb {
            width: 52px;
            height: 52px;
            border-radius: 8px;
            object-fit: cover;
            flex-shrink: 0;
            border: 1px solid #f0f0f0;
        }

        .item-info { flex-grow: 1; }
        .item-info strong { font-size: 13px; font-weight: 700; color: #1f2a40; display: block; }
        .item-info small  { font-size: 11px; color: #888; }
        .item-info .item-price {
            font-size: 13px;
            font-weight: 800;
            color: #ff5c1c;
            margin-top: 2px;
            display: block;
        }

        .item-actions { display: flex; gap: 8px; flex-shrink: 0; }
        .btn-edit-item {
            width: 32px; height: 32px;
            border-radius: 8px;
            border: 1.5px solid #ddd;
            background: #fff;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center;
            font-size: 12px; color: #1f2a40;
            transition: 0.2s;
        }
        .btn-edit-item:hover { border-color: #ff5c1c; color: #ff5c1c; background: #fff3ee; }
        .btn-del-item {
            width: 32px; height: 32px;
            border-radius: 8px;
            border: 1.5px solid #ddd;
            background: #fff;
            cursor: pointer;
            display: flex; align-items: center; justify-content: center;
            font-size: 12px; color: #888;
            transition: 0.2s;
        }
        .btn-del-item:hover { border-color: #dc3545; color: #dc3545; background: #fff5f5; }

        /* ── BADGE ── */
        .cat-badge {
            font-size: 10px;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 20px;
            margin-left: 6px;
        }
        .cat-veg       { background: #d4edda; color: #28a745; }
        .cat-cheese    { background: #fff3cd; color: #ff9800; }
        .cat-grilled   { background: #ffe0b2; color: #fb8c00; }
        .cat-special   { background: #e1bee7; color: #8e24aa; }
        .cat-beverages { background: #d1ecf1; color: #17a2b8; }

        /* ── TOAST ── */
        .toast-msg {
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
        .toast-msg.show { transform: translateY(0); opacity: 1; }
        .toast-msg.success i { color: #28a745; }
        .toast-msg.error   i { color: #dc3545; }

        /* ── DELETE CONFIRM MODAL ── */
        .confirm-overlay {
            position: fixed; inset: 0;
            background: rgba(31,42,64,0.6);
            z-index: 9998;
            display: none;
            align-items: center;
            justify-content: center;
        }
        .confirm-overlay.show { display: flex; }
        .confirm-box {
            background: #fff;
            border-radius: 14px;
            padding: 32px 28px;
            text-align: center;
            max-width: 320px;
            width: 90%;
            animation: popIn 0.25s ease both;
        }
        @keyframes popIn {
            from { opacity:0; transform:scale(0.8); }
            to   { opacity:1; transform:scale(1); }
        }
        .confirm-box i { font-size: 2rem; color: #dc3545; margin-bottom: 12px; display: block; }
        .confirm-box h5 { font-size: 16px; font-weight: 700; color: #1f2a40; margin-bottom: 6px; }
        .confirm-box p  { font-size: 13px; color: #888; margin-bottom: 20px; }
        .confirm-actions { display: flex; gap: 10px; }
        .btn-confirm-cancel {
            flex: 1; padding: 10px;
            border: 1.5px solid #ddd; border-radius: 8px;
            background: #fff; cursor: pointer;
            font-size: 13px; font-weight: 600; color: #888;
            font-family: 'Segoe UI', sans-serif; transition: 0.2s;
        }
        .btn-confirm-cancel:hover { border-color: #888; }
        .btn-confirm-delete {
            flex: 1; padding: 10px;
            background: #dc3545; color: #fff;
            border: none; border-radius: 8px;
            cursor: pointer; font-size: 13px;
            font-weight: 700; font-family: 'Segoe UI', sans-serif;
            transition: 0.2s;
        }
        .btn-confirm-delete:hover { background: #c82333; }

        /* ── EMPTY / LOADING ── */
        .empty-list {
            text-align: center; padding: 40px; color: #bbb;
        }
        .empty-list i { font-size: 2rem; display: block; margin-bottom: 10px; }

        @media (max-width: 1024px) {
            .menu-layout { grid-template-columns: 1fr; }
            .form-card   { position: static; }
        }
    </style>
</head>
<body>

<!-- TOAST -->
<div class="toast-msg" id="toastMsg">
    <i class="fa-solid fa-circle-check"></i>
    <span id="toastText">Done!</span>
</div>

<!-- DELETE CONFIRM -->
<div class="confirm-overlay" id="confirmOverlay">
    <div class="confirm-box">
        <i class="fa-solid fa-trash-can"></i>
        <h5>Delete Item?</h5>
        <p>This action cannot be undone. The menu item will be permanently removed.</p>
        <div class="confirm-actions">
            <button class="btn-confirm-cancel" onclick="closeConfirm()">Cancel</button>
            <button class="btn-confirm-delete" onclick="confirmDelete()">Delete</button>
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
            <li class="nav-item active">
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
            <div>
                <h4><i class="fa-solid fa-plus me-2" style="color:#ff5c1c;"></i>Menu Management</h4>
                <small>Add, edit and delete menu items</small>
            </div>
        </div>

        <div class="menu-layout">

            <!-- LEFT — FORM -->
            <div>
                <div class="form-card">

                    <!-- Edit mode banner -->
                    <div class="edit-mode-banner" id="editBanner">
                        <i class="fa-solid fa-pen-to-square"></i>
                        Editing existing item
                    </div>

                    <div class="form-card-title" id="formTitle">
                        <i class="fa-solid fa-plus"></i> Add New Item
                    </div>

                    <input type="hidden" id="editId">
                    <input type="hidden" id="existingImage">

                    <label class="form-label-custom">Item Name</label>
                    <input type="text" id="itemName" class="input-custom" placeholder="e.g. Cheese Blast Triple">

                    <label class="form-label-custom">Description</label>
                    <textarea id="description" class="input-custom" rows="2"
                              placeholder="Short description of the item..."
                              style="resize:none;"></textarea>

                    <div class="row g-2 mb-0">
                        <div class="col-6">
                            <label class="form-label-custom">Price (₹)</label>
                            <input type="number" id="price" class="input-custom"
                                   placeholder="0.00" min="0" step="0.5">
                        </div>
                        <div class="col-6">
                            <label class="form-label-custom">Category</label>
                            <select id="category" class="input-custom">
                                <option value="">Select category</option>
                                <option value="veg">Veg</option>
                                <option value="cheese">Cheese</option>
                                <option value="grilled">Grilled</option>
                                <option value="special">Special</option>
                                <option value="beverages">Beverages</option>
                            </select>
                        </div>
                    </div>

                    <label class="form-label-custom">Item Image</label>
                    <div class="upload-area" id="uploadArea">
                        <input type="file" id="imageFile" accept="image/*"
                               onchange="previewImage(this)">
                        <img id="imgPreview" src="" alt="Preview">
                        <i class="fa-solid fa-cloud-arrow-up" id="uploadIcon"></i>
                        <p id="uploadText">Click or drag image here</p>
                        <p class="file-name" id="fileName"></p>
                    </div>

                    <button class="btn-submit" onclick="submitForm()">
                        <i class="fa-solid fa-plus" id="submitIcon"></i>
                        <span id="submitText">Add Item</span>
                    </button>
                    <button class="btn-cancel" id="cancelBtn" onclick="resetForm()">
                        <i class="fa-solid fa-xmark me-1"></i> Cancel Edit
                    </button>
                </div>
            </div>

            <!-- RIGHT — LIST -->
            <div>
                <div class="list-card">
                    <div class="list-header">
                        <h6><i class="fa-solid fa-list"></i> Menu Items
                            <span id="itemCount"
                                  style="font-size:11px; color:#888; font-weight:500;"></span>
                        </h6>
                        <input type="text" class="search-input" id="searchItems"
                               placeholder="Search items..." oninput="filterItems()">
                    </div>
                    <div id="menuItemsList">
                        <div class="empty-list">
                            <i class="fa-solid fa-spinner fa-spin"></i>
                            Loading...
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
    let allItems     = [];
    let deleteTarget = null;

    /* ── LOAD ITEMS ── */
    function loadItems() {
        fetch('<%=path%>/getMenuServlet')
            .then(res => res.json())
            .then(data => {
                allItems = data;
                renderList(data);
            })
            .catch(() => {
                document.getElementById('menuItemsList').innerHTML =
                    `<div class="empty-list"><i class="fa-solid fa-triangle-exclamation"></i>Failed to load items.</div>`;
            });
    }

    /* ── RENDER LIST ── */
    function renderList(items) {
        const list = document.getElementById('menuItemsList');
        document.getElementById('itemCount').textContent = '(' + items.length + ')';

        if (items.length === 0) {
            list.innerHTML = `<div class="empty-list">
                <i class="fa-solid fa-utensils"></i>No items found.</div>`;
            return;
        }

        list.innerHTML = items.map(item => `
            <div class="menu-item-row" id="row-${item.id}">
                <img class="item-thumb"
                     src="<%=path%>/img/${item.imagePath}"
                     onerror="this.src='<%=path%>/img/placeholder.jpg'"
                     alt="${item.itemName}">
                <div class="item-info">
                    <strong>${item.itemName}
                        <span class="cat-badge cat-${item.category.toLowerCase()}">
                            ${item.category.toUpperCase()}
                        </span>
                    </strong>
                    <small>${item.description || '—'}</small>
                    <span class="item-price">₹${parseFloat(item.price).toFixed(2)}</span>
                </div>
                <div class="item-actions">
                    <button class="btn-edit-item" onclick='loadEdit(${JSON.stringify(item)})'>
                        <i class="fa-solid fa-pen"></i>
                    </button>
                    <button class="btn-del-item" onclick="askDelete(${item.id}, '${item.itemName.replace(/'/g,"\\'")}')">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                </div>
            </div>`).join('');
    }

    /* ── FILTER ── */
    function filterItems() {
        const q = document.getElementById('searchItems').value.toLowerCase();
        const filtered = allItems.filter(i =>
            i.itemName.toLowerCase().includes(q) ||
            i.category.toLowerCase().includes(q)
        );
        renderList(filtered);
    }

    /* ── IMAGE PREVIEW ── */
    function previewImage(input) {
        const file    = input.files[0];
        const preview = document.getElementById('imgPreview');
        const icon    = document.getElementById('uploadIcon');
        const text    = document.getElementById('uploadText');
        const fname   = document.getElementById('fileName');
        const area    = document.getElementById('uploadArea');

        if (file) {
            const reader = new FileReader();
            reader.onload = e => {
                preview.src     = e.target.result;
                preview.style.display = 'block';
                icon.style.display    = 'none';
                text.style.display    = 'none';
                fname.textContent     = file.name;
                area.classList.add('has-image');
            };
            reader.readAsDataURL(file);
        }
    }

    /* ── SUBMIT (ADD / EDIT) ── */
    function submitForm() {
        const itemName    = document.getElementById('itemName').value.trim();
        const description = document.getElementById('description').value.trim();
        const price       = document.getElementById('price').value.trim();
        const category    = document.getElementById('category').value;
        const imageFile   = document.getElementById('imageFile').files[0];
        const editId      = document.getElementById('editId').value;
        const existingImg = document.getElementById('existingImage').value;

        if (!itemName || !price || !category) {
            showToast('Please fill all required fields.', 'error');
            return;
        }

        const formData = new FormData();
        formData.append('action',        editId ? 'edit' : 'add');
        formData.append('itemName',      itemName);
        formData.append('description',   description);
        formData.append('price',         price);
        formData.append('category',      category);
        formData.append('existingImage', existingImg);
        if (editId)    formData.append('id', editId);
        if (imageFile) formData.append('imageFile', imageFile);

        const btn = document.querySelector('.btn-submit');
        btn.disabled = true;
        btn.innerHTML = `<i class="fa-solid fa-spinner fa-spin"></i> Saving...`;

        fetch('<%=path%>/addMenuServlet', { method: 'POST', body: formData })
            .then(res => res.json())
            .then(data => {
                btn.disabled = false;
                btn.innerHTML = `<i class="fa-solid fa-plus" id="submitIcon"></i>
                                 <span id="submitText">${editId ? 'Update Item' : 'Add Item'}</span>`;
                if (data.success) {
                    showToast(data.message, 'success');
                    resetForm();
                    loadItems();
                } else {
                    showToast(data.message || 'Something went wrong.', 'error');
                }
            })
            .catch(() => {
                btn.disabled = false;
                btn.innerHTML = `<i class="fa-solid fa-plus"></i> Add Item`;
                showToast('Network error. Try again.', 'error');
            });
    }

    /* ── LOAD EDIT ── */
    function loadEdit(item) {
        document.getElementById('editId').value           = item.id;
        document.getElementById('itemName').value         = item.itemName;
        document.getElementById('description').value      = item.description || '';
        document.getElementById('price').value            = item.price;
        document.getElementById('category').value         = item.category.toLowerCase();
        document.getElementById('existingImage').value    = item.imagePath;

        // show existing image in preview
        const preview = document.getElementById('imgPreview');
        preview.src   = '<%=path%>/img/' + item.imagePath;
        preview.style.display = 'block';
        document.getElementById('uploadIcon').style.display = 'none';
        document.getElementById('uploadText').style.display = 'none';
        document.getElementById('fileName').textContent     = item.imagePath;
        document.getElementById('uploadArea').classList.add('has-image');

        // update UI
        document.getElementById('editBanner').style.display  = 'flex';
        document.getElementById('cancelBtn').style.display   = 'block';
        document.getElementById('formTitle').innerHTML = `<i class="fa-solid fa-pen" style="color:#ff5c1c;"></i> Edit Item`;
        document.querySelector('.btn-submit').innerHTML =
            `<i class="fa-solid fa-floppy-disk"></i> <span>Update Item</span>`;

        // scroll to form
        document.querySelector('.form-card').scrollIntoView({ behavior: 'smooth' });
    }

    /* ── RESET FORM ── */
    function resetForm() {
        document.getElementById('editId').value        = '';
        document.getElementById('existingImage').value = '';
        document.getElementById('itemName').value      = '';
        document.getElementById('description').value   = '';
        document.getElementById('price').value         = '';
        document.getElementById('category').value      = '';
        document.getElementById('imageFile').value     = '';

        const preview = document.getElementById('imgPreview');
        preview.style.display = 'none';
        preview.src = '';
        document.getElementById('uploadIcon').style.display = 'block';
        document.getElementById('uploadText').style.display = 'block';
        document.getElementById('fileName').textContent     = '';
        document.getElementById('uploadArea').classList.remove('has-image');

        document.getElementById('editBanner').style.display = 'none';
        document.getElementById('cancelBtn').style.display  = 'none';
        document.getElementById('formTitle').innerHTML = `<i class="fa-solid fa-plus" style="color:#ff5c1c;"></i> Add New Item`;
        document.querySelector('.btn-submit').innerHTML =
            `<i class="fa-solid fa-plus"></i> <span>Add Item</span>`;
    }

    /* ── DELETE ── */
    function askDelete(id, name) {
        deleteTarget = id;
        document.querySelector('.confirm-box p').textContent =
            '"' + name + '" will be permanently removed.';
        document.getElementById('confirmOverlay').classList.add('show');
    }

    function closeConfirm() {
        deleteTarget = null;
        document.getElementById('confirmOverlay').classList.remove('show');
    }

    function confirmDelete() {
        if (!deleteTarget) return;
        fetch('<%=path%>/deleteMenuServlet', {
            method:  'POST',
            headers: { 'Content-Type': 'application/json' },
            body:    JSON.stringify({ id: deleteTarget })
        })
            .then(res => res.json())
            .then(data => {
                closeConfirm();
                if (data.success) {
                    showToast('Item deleted successfully.', 'success');
                    loadItems();
                } else {
                    showToast(data.message || 'Delete failed.', 'error');
                }
            })
            .catch(() => {
                closeConfirm();
                showToast('Network error.', 'error');
            });
    }

    /* ── TOAST ── */
    function showToast(msg, type) {
        const t    = document.getElementById('toastMsg');
        const icon = t.querySelector('i');
        document.getElementById('toastText').textContent = msg;
        t.className = 'toast-msg ' + (type || 'success');
        icon.className = type === 'error'
            ? 'fa-solid fa-circle-exclamation'
            : 'fa-solid fa-circle-check';
        t.classList.add('show');
        setTimeout(() => t.classList.remove('show'), 3000);
    }

    /* ── INIT ── */
    loadItems();
</script>

</body>
</html>
