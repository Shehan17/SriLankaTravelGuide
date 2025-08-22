const cards = document.querySelectorAll('.district_card');

cards.forEach(card => {
    const clouds = card.querySelectorAll('.cloud');
    
    card.addEventListener('mousemove', e => {
        const rect = card.getBoundingClientRect();
        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;

        clouds.forEach((cloud, i) => {
            const offsetX = x * 0.03 * (i+1);
            const offsetY = y * 0.02 * (i+1);
            cloud.style.transform = `translateX(calc(-50% + ${offsetX}px)) translateY(${offsetY}px)`;
        });
    });

    card.addEventListener('mouseleave', () => {
        clouds.forEach(cloud => {
            cloud.style.transform = 'translateX(-50%) translateY(0px)';
        });
    });
});
