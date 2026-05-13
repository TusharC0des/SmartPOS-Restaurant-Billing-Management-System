function initMap() {
    // Coordinate for Mahalaxmi Sandwich Center (Pune/Kolhapur area)
    const storeLocation = { lat: 18.5204, lng: 73.8567 }; 

    const map = new google.maps.Map(document.getElementById("map"), {
        zoom: 14,
        center: storeLocation,
        // Disable default UI for a cleaner POS look
        disableDefaultUI: true,
        styles: [
            {
                "featureType": "all",
                "elementType": "geometry.fill",
                "stylers": [{ "color": "#f5f5f5" }]
            },
            {
                "featureType": "water",
                "elementType": "geometry",
                "stylers": [{ "color": "#c9c9c9" }]
            }
        ]
    });

    // Add a marker with your theme color
    new google.maps.Marker({
        position: storeLocation,
        map: map,
        title: "Mahalaxmi Sandwich Center"
    });
}