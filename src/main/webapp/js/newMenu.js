// Function to handle saving the menu item
document.getElementById('saveBtn').onclick = () => {
    // 1. Get values from the form
    const name = document.getElementById('inputName').value.trim();
    const price = document.getElementById('inputPrice').value.trim();
    const category = document.getElementById('inputCategory').value;
    const desc = document.getElementById('inputDesc').value.trim();
    const previewImg = document.getElementById('previewImg').src;

    // 2. Validation: Ensure required fields are not empty
    if (!name || !price || !category) {
        alert("Please fill in Name, Price, and Category!");
        return;
    }

    // 3. Create the item object
    const newItem = {
        name: name,
        price: parseFloat(price), // Store as number for calculations
        category: category,
        desc: desc || "No description provided.",
        image: previewImg
    };

    // 4. Persistence: Store in localStorage
    try {
        let menuItems = JSON.parse(localStorage.getItem('myMenu')) || [];
        menuItems.push(newItem);
        localStorage.setItem('myMenu', JSON.stringify(menuItems));

        alert("Item added successfully!");
        window.location.href = "index.jsp"; // Redirect to dashboard
    } catch (e) {
        // Handle cases where localStorage might be full (e.g., too many large images)
        alert("Error saving: Storage might be full. Try a smaller image.");
        console.error("Storage error:", e);
    }
};

// --- Live Image Preview Logic ---
const dropZone = document.getElementById('dropZone');
const fileInput = document.getElementById('fileInput');

// Trigger file input when clicking the dash zone
dropZone.onclick = () => fileInput.click();

fileInput.onchange = (e) => {
    const file = e.target.files[0];
    
    // Check if file exists and is an image
    if (file && file.type.startsWith('image/')) {
        const reader = new FileReader();
        
        reader.onload = (event) => {
            // Update the live preview image
            document.getElementById('previewImg').src = event.target.result;
        };
        
        reader.readAsDataURL(file); // Convert image to base64 string
    } else {
        alert("Please select a valid image file.");
    }
};