
const slider = document.querySelector('.card_wrapper');
const leftArrow = document.querySelector('.left-arrow');
const rightArrow = document.querySelector('.right-arrow');

// Amount to scroll per click (adjust according to card width + gap)
const scrollAmount = 400;

// Initialize button visibility
updateArrows();

rightArrow.addEventListener('click', () => {
    slider.scrollBy({ left: scrollAmount, behavior: 'smooth' });
    setTimeout(updateArrows, 300); // Update after scroll animation
});

leftArrow.addEventListener('click', () => {
    slider.scrollBy({ left: -scrollAmount, behavior: 'smooth' });
    setTimeout(updateArrows, 300);
});

// Function to show/hide arrows
function updateArrows() {
    const maxScrollLeft = slider.scrollWidth - slider.clientWidth;

    // If scroll is at the extreme left, hide left arrow
    if (slider.scrollLeft <= 0) {
        leftArrow.style.display = 'none';
    } else {
        leftArrow.style.display = 'block';
    }

    // If scroll is at the extreme right, hide right arrow
    if (slider.scrollLeft >= maxScrollLeft - 1) { // -1 to account for float issues
        rightArrow.style.display = 'none';
    } else {
        rightArrow.style.display = 'block';
    }
}

// Optional: Update arrows on manual scroll (drag/swipe)
slider.addEventListener('scroll', updateArrows);
function updateArrows() {
    const maxScrollLeft = slider.scrollWidth - slider.clientWidth;

    // Smoothly hide/show arrows using CSS class
    if (slider.scrollLeft <= 0) {
        leftArrow.classList.add('hidden');
    } else {
        leftArrow.classList.remove('hidden');
    }

    if (slider.scrollLeft >= maxScrollLeft - 1) {
        rightArrow.classList.add('hidden');
    } else {
        rightArrow.classList.remove('hidden');
    }
}
