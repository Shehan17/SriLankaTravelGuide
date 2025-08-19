const navLinks = document.querySelectorAll('.nav-links li a');
const navLinksContainer = document.querySelector('.nav-links');

const underline = document.createElement('div');
underline.style.position = 'absolute';
underline.style.height = '4px';
underline.style.borderRadius = '2px';
underline.style.backgroundColor = '#D9D9D9';
underline.style.bottom = '0';
underline.style.left = '0';
underline.style.width = '0px';
underline.style.transform = 'scaleX(0)';
underline.style.transition = 'transform 0.3s ease, left 0.3s ease, width 0.3s ease';
navLinksContainer.appendChild(underline);

navLinks.forEach(link => {
    link.addEventListener('mouseenter', () => {
        const linkLeft = link.offsetLeft;
        const linkWidth = link.offsetWidth;

        // Move underline
        underline.style.left = linkLeft + 'px';
        underline.style.width = linkWidth + 'px';

        // Animate expand from left
        underline.style.transformOrigin = 'left center';
        underline.style.transform = 'scaleX(1)';
    });
});

navLinksContainer.addEventListener('mouseleave', () => {
    // Shrink from right
    underline.style.transformOrigin = 'right center';
    underline.style.transform = 'scaleX(0)';
});
