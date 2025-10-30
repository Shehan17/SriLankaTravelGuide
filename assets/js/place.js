

// Show button after scrolling 300px
window.addEventListener("scroll", () => {
    const btn = document.getElementById("backToTop");
    if (window.scrollY > 300) {
        btn.classList.add("show");
    } else {
        btn.classList.remove("show");
    }
});

// Smooth scroll to top
document.getElementById("backToTop").addEventListener("click", () => {
    window.scrollTo({ top: 0, behavior: "smooth" });
});
/* Handle Star Click */
const stars = document.querySelectorAll('#ratingStars i');
const ratingInput = document.getElementById('ratingInput');
stars.forEach(star => {
    star.addEventListener('click', () => {
        const rating = star.getAttribute('data-star');
        ratingInput.value = rating;
        stars.forEach(s => s.classList.remove('active'));
        for (let i = 0; i < rating; i++) stars[i].classList.add('active');
    });
});

/* Filter Comments */
document.querySelectorAll('.filter-btn').forEach(btn => {
    btn.addEventListener('click', () => {
        document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        const selected = btn.dataset.stars;
        document.querySelectorAll('.comment').forEach(c => {
            c.style.display = (selected === 'all' || c.dataset.rating === selected) ? 'flex' : 'none';
        });
    });
});

