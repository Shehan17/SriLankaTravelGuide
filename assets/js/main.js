document.addEventListener("DOMContentLoaded", function () {

  //=============MAP Functions===========================
  const svg = document.getElementById('sriLankaMap');
  const paths = svg.querySelectorAll('path[name]');  // all paths with a name attribute
  console.log(svg);
  paths.forEach(path => {
    path.addEventListener('click', () => {
      const district = path.getAttribute('name');
      // Redirect to PHP page with district as GET param
      window.location.href = `places.php?district=${encodeURIComponent(district)}`;
    });
  });
  //=======================================================





});

