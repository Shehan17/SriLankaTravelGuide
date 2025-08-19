document.addEventListener("DOMContentLoaded", function () {
  const searchBox = document.querySelector(".searchBox");
  const searchInput = document.querySelector(".searchInput");

  searchInput.addEventListener("focus", function () {
    searchBox.style.width = "800px";
  });


  searchInput.addEventListener("blur", function () {
    if (searchInput.value.trim() === "") {
      searchBox.style.width = "400px";
    }
  });

  const svg = document.getElementById('sriLankaMap');
  const paths = svg.querySelectorAll('path[name]');  // all paths with a name attribute

  paths.forEach(path => {
    path.addEventListener('click', () => {
      const district = path.getAttribute('name');
      // Redirect to PHP page with district as GET param
      window.location.href = `places.php?district=${encodeURIComponent(district)}`;
    });

    path.addEventListener('mouseenter', () => {
      path.style.fillOpacity = 0.7;
    });
    path.addEventListener('mouseleave', () => {
      path.style.fillOpacity = 1;
    });


  });

});


document.addEventListener("scroll", function () {
  const scrollPosition = window.scrollY;
  const parallax = document.querySelector(".parallax::before");
  document.documentElement.style.setProperty("--scrollY", scrollPosition * 0.5 + "px");
});

const scrollTopBtn = document.getElementById("scrollTopBtn");

window.addEventListener("scroll", function () {
  if (document.body.scrollTop > 200 || document.documentElement.scrollTop > 200) {
    scrollTopBtn.style.display = "block";
  } else {
    scrollTopBtn.style.display = "none";
  }
});

// Smooth scroll to top on click
scrollTopBtn.addEventListener("click", function () {
  window.scrollTo({
    top: 0,
    behavior: "smooth"
  });
});
