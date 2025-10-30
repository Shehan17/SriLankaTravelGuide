function startSlideshow(slideshow) {
    const images = JSON.parse(slideshow.dataset.images);
    if (images.length < 2) return;

    const imgTag = slideshow.querySelector('img');
    let index = 0;

    setInterval(() => {
        const nextIndex = (index + 1) % images.length;

        const nextImg = document.createElement('img');
        nextImg.src = images[nextIndex].image_path;
        nextImg.alt = images[nextIndex].caption;
        nextImg.style.position = 'absolute';
        nextImg.style.top = '0';
        nextImg.style.left = '0';
        nextImg.style.width = '100%';
        nextImg.style.height = '100%';
        nextImg.style.objectFit = 'cover';
        nextImg.style.opacity = '0';
        nextImg.style.transition = 'opacity 1s ease';
        slideshow.appendChild(nextImg);

        setTimeout(() => { nextImg.style.opacity = '1'; }, 50);

        setTimeout(() => {
            imgTag.src = nextImg.src;
            imgTag.alt = nextImg.alt;
            slideshow.removeChild(nextImg);
        }, 1050);

        index = nextIndex;
    }, 6000); // Change 6000 for slower/faster
}

// Intersection Observer to detect when cards enter viewport
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            startSlideshow(entry.target.querySelector('.slideshow'));
            observer.unobserve(entry.target); // Only start once
        }
    });
}, { threshold: 0.3 }); // 30% visible

document.querySelectorAll('.place_card').forEach(card => {
    observer.observe(card);
});
