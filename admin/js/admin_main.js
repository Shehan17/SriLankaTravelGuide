console.log("Admin panel JS loaded");

// Example: confirm before deleting
document.querySelectorAll('button').forEach(btn => {
    btn.addEventListener('click', () => {
        if(btn.textContent === 'Delete'){
            if(!confirm("Are you sure to delete this item?")){
                event.preventDefault();
            }
        }
    });
});
