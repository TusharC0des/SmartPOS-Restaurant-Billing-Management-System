<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customize Order - Mahalaxmi</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <link rel="stylesheet" href="<%=path%>/css/style.css">
</head>

<body class="modal-open-style">

<div class="customize-overlay">
    <div class="customize-card">
        
        <!-- CLOSE BUTTON -->
        <button class="close-btn" onclick="window.history.back()">
            <i class="fa-solid fa-xmark"></i>
        </button>

        <div class="row g-0">
            
            <!-- LEFT SIDE - PRODUCT IMAGE & INFO -->
            <div class="col-md-6 p-4 border-end">
                
                <!-- PRODUCT IMAGE -->
                <div class="image-container position-relative">
                    <img id="displayImg" 
                         class="product-img" 
                         src="https://images.unsplash.com/photo-1528733918455-5a59687cedf0?q=80&w=800" 
                         alt="Product">
                    <span class="badge category-badge" id="displayCategory">CHEESE</span>
                </div>

                <!-- PRODUCT DETAILS -->
                <div class="mt-4">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <h2 id="displayName" class="fw-bold m-0">Cheese Blast Triple</h2>
                            <p id="displayDesc" class="text-muted mt-2">Loaded with Mozzarella, Cheddar, and Processed cheese with herbs.</p>
                        </div>
                        <div class="text-end">
                            <span id="displayPriceBase" class="price-tag">₹180</span>
                            <div class="small text-muted fw-bold">PER ITEM</div>
                        </div>
                    </div>

                    <!-- INFO PILLS -->
                    <div class="d-flex gap-2 mt-3">
                        <div class="info-pill">
                            <i class="fa-regular fa-clock me-1"></i> 15-20 mins
                        </div>
                        <div class="info-pill">
                            <i class="fa-solid fa-bolt me-1"></i> 120 cal
                        </div>
                        <div class="info-pill">
                            <i class="fa-regular fa-thumbs-up me-1"></i> 98% liked
                        </div>
                    </div>
                </div>
            </div>

            <!-- RIGHT SIDE - CUSTOMIZE FORM -->
            <div class="col-md-6 p-4 d-flex flex-column">
                
                <!-- HEADER -->
                <div class="d-flex align-items-center mb-4">
                    <div class="icon-box-small me-2">
                        <i class="fa-solid fa-list-check"></i>
                    </div>
                    <h5 class="fw-bold m-0">Customize Order</h5>
                </div>

                <!-- FORM START -->
                <form id="customizeForm" method="POST" action="<%=path%>/customizeServlet">
                    
                    <!-- HIDDEN FIELDS -->
                    <input type="hidden" id="itemId" name="itemId" value="">
                    <input type="hidden" id="itemName" name="itemName" value="">
                    <input type="hidden" id="basePrice" name="basePrice" value="">

                    <!-- QUANTITY SECTION -->
                    <span class="section-label">QUANTITY</span>
                    <div class="qty-box mb-4">
                        <button type="button" class="qty-btn" onclick="changeQty(-1)">
                            <i class="fa-solid fa-minus"></i>
                        </button>
                        <span class="qty-val" id="qtyCount">1</span>
                        <button type="button" class="qty-btn" onclick="changeQty(1)">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>

                    <!-- KITCHEN NOTES SECTION -->
                    <span class="section-label">KITCHEN NOTES</span>
                    <textarea 
                        id="notes" 
                        name="kitchenNotes"
                        class="form-control mb-4" 
                        rows="4" 
                        placeholder="e.g. No onions, make it spicy..."></textarea>

                    <!-- TOTAL & ACTION -->
                    <div class="mt-auto">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="text-muted fw-bold small">TOTAL AMOUNT</span>
                            <h2 class="fw-bold m-0" id="totalPrice">₹180</h2>
                        </div>
                        <button type="submit" class="btn-add" id="addToBucketBtn">
                            <i class="fa-solid fa-basket-shopping me-2"></i> Add to Bucket
                        </button>
                    </div>

                </form>
                <!-- FORM END -->

            </div>

        </div>
    </div>
</div>

<!-- SCRIPTS -->
<script>
    const qtyCount = document.getElementById('qtyCount');
    const displayPriceBase = document.getElementById('displayPriceBase');
    const totalPrice = document.getElementById('totalPrice');
    const basePrice = document.getElementById('basePrice');
    const customizeForm = document.getElementById('customizeForm');

    let quantity = 1;

    function changeQty(change) {
        quantity += change;
        if (quantity < 1) quantity = 1;
        qtyCount.textContent = quantity;
        updateTotal();
    }

    function updateTotal() {
        const price = parseFloat(basePrice.value) || 0;
        const total = price * quantity;
        totalPrice.textContent = '₹' + total.toFixed(2);
    }

    window.addEventListener('load', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const itemId   = urlParams.get('itemId');
        const itemName = urlParams.get('itemName');
        const price    = urlParams.get('price');
        const image    = urlParams.get('image');
        const category = urlParams.get('category');
        const desc     = urlParams.get('desc');

        if (itemId) {
            document.getElementById('itemId').value    = itemId;
            document.getElementById('itemName').value  = itemName;
            document.getElementById('basePrice').value = price;
            document.getElementById('displayName').textContent     = itemName;
            document.getElementById('displayDesc').textContent     = desc;
            document.getElementById('displayPriceBase').textContent = '₹' + price;
            document.getElementById('displayImg').src              = image;
            document.getElementById('displayCategory').textContent = category.toUpperCase();
            updateTotal();
        }
    });

    // ── UPDATED: save to localStorage instead of submitting to servlet ──
    customizeForm.addEventListener('submit', function(e) {
        e.preventDefault();

        const id    = document.getElementById('itemId').value;
        const name  = document.getElementById('itemName').value;
        const price = parseFloat(document.getElementById('basePrice').value) || 0;
        const qty   = quantity;

        // Read existing bucket
        let bucket = JSON.parse(localStorage.getItem("mahalaxmi_bucket") || "[]");

        const existing = bucket.find(i => i.id === String(id));
        if (existing) {
            existing.qty += qty;
        } else {
            bucket.push({ id: String(id), name, price, qty });
        }

        localStorage.setItem("mahalaxmi_bucket", JSON.stringify(bucket));

        // Go back to index and auto-open bucket
        window.location.href = "<%=path%>/index.jsp?openBucket=true";
    });
</script>
</body>
</html>
