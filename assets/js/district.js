
//==================Search Funtion=======================



// JS live filter
document.getElementById("searchInput").addEventListener("keyup", function () {
    let filter = this.value.toLowerCase();
    let cards = document.querySelectorAll(".place_card");

    cards.forEach(card => {
        let name = card.querySelector("h3").textContent.toLowerCase();
        let desc = card.querySelector("p").textContent.toLowerCase();

        if (name.includes(filter) || desc.includes(filter)) {
            card.style.display = "block";
        } else {
            card.style.display = "none";
        }
    });
});


//=======================================================
