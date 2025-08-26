document.addEventListener("DOMContentLoaded", function () {

  //=============MAP Functions===========================
  const svg = document.getElementById('sriLankaMap');
  const paths = svg.querySelectorAll('path[name]');  // all paths with a name attribute
  const tooltip = document.getElementById('tooltip');

  console.log(svg);
  paths.forEach(path => {
    path.addEventListener('click', () => {
      const district = path.getAttribute('name');
      // Redirect to PHP page with district as GET param
      window.location.href = `district.php?district=${encodeURIComponent(district)}`;

      path.addEventListener('mousemove', (e) => {

        tooltip.style.left = e.pageX + 10 + 'px'; // slight offset
        tooltip.style.top = e.pageY + 10 + 'px';
        tooltip.textContent = path.getAttribute('name');
        tooltip.style.display = 'block';
      });

      path.addEventListener('mouseleave', () => {
        tooltip.style.display = 'none';
      });
    });
  });
  //=======================================================





});
