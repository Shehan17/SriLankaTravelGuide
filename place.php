  <?php
  include 'includes/db_connect.php';
  include 'includes/header.php';

  // Get place ID from URL
  $placeID = isset($_GET['id']) ? trim($_GET['id']) : "";

  if ($placeID === "") {
    die("<h2>No place selected!</h2>");
  }

  // Fetch place details including latitude and longitude
  $sql = "SELECT place_name, place_full_description, place_average_rating, latitude, longitude 
          FROM place 
          WHERE place_id = ?";

  $stmt = $conn->prepare($sql);
  if (!$stmt) {
    die("Prepare failed: " . $conn->error);
  }

  $stmt->bind_param("i", $placeID);
  $stmt->execute();
  $result = $stmt->get_result();
  ?>

  <style>
    /* ---------------- FONTS ---------------- */
    @font-face {
      font-family: 'Dongle';
      src: url('assets/fonts/Dongle-Light.ttf') format('truetype');
      font-weight: 400;
    }

    @font-face {
      font-family: 'FounFree';
      src: url('assets/fonts/FounFreeRegular-gw1GR.otf') format('opentype');
      font-weight: 400;
    }

    @font-face {
      font-family: 'Roboto';
      src: url('assets/fonts/Roboto-Regular.ttf') format('truetype');
      font-weight: 400;
    }

    /* ---------------- BASE BODY ---------------- */
    body {
      background-color: rgb(43, 29, 29);
      color: white;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
      font-family: 'Dongle', sans-serif;
    }

    /* ---------------- PLACE SECTION ---------------- 
    if you want to change the size of the discription of the place */
    .place-container {
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 90px 50px;
      max-width: 1500px;
      margin: 0 auto;
      text-align: left;
    }

    .place-container h1 {
      font-family: 'FounFree', sans-serif;
      font-size: 100px;
      margin-bottom: 0px;
      font-weight: 700;
      color: #fff;
    }

    .quote-line {
      font-style: italic;
      font-size: 2.2em;
      margin-bottom: 0px;
      color: #ffd700;
      font-family: 'Dongle', sans-serif;
    }

    .place-description {
      line-height: 1.0;
      font-size: 2.5em;
      margin-bottom: 40px;
      white-space: pre-line;
      color: #fff;
      font-family: 'Dongle', sans-serif;
    }

    /* ---------------- MAP SECTION ---------------- */
    .map-wrapper {
      display: flex;
      justify-content: center;
      margin-bottom: 50px;
    }

    .map-card {
      width: 800px;
      height: 450px;
      border-radius: 25px;
      overflow: hidden;
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(15px);
      -webkit-backdrop-filter: blur(15px);
      border: 2px solid rgba(255, 255, 255, 0.3);
      box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
      position: relative;
    }

    .map-card iframe {
      width: 100%;
      height: 100%;
      border: 0;
      display: block;
    }

    .map-card .view-map-btn {
      position: absolute;
      bottom: 15px;
      left: 50%;
      transform: translateX(-50%);
      background: rgba(255, 255, 255, 0.9);
      color: #333;
      padding: 12px 25px;
      border-radius: 20px;
      text-decoration: none;
      font-family: 'Dongle', sans-serif;
      font-weight: 600;
      font-size: 1.9em;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
      transition: background 0.3s ease, transform 0.3s ease;
    }

    .map-card .view-map-btn:hover {
      background: rgba(255, 255, 255, 1);
      transform: translateX(-50%) translateY(-3px);
    }

    .share-links {
      display: flex;
      gap: 15px;
      justify-content: center;
      margin-top: 15px;
    }

    .share-btn {
      background: rgba(255, 255, 255, 0.9);
      color: #333;
      padding: 8px 15px;
      border-radius: 20px;
      text-decoration: none;
      font-weight: 600;
      font-size: 0.9em;
      border: none;
      cursor: pointer;
      transition: background 0.3s ease, transform 0.3s ease;
      font-family: 'Dongle', sans-serif;
    }

    .share-btn:hover {
      background: rgba(255, 255, 255, 1);
      transform: translateY(-2px);
    }

    @media (max-width: 900px) {
      .map-card {
        width: 95%;
        height: 300px;
      }
    }

    !--===============COMMENTS SECTION===============--><style>

    /* Updated Comment Section Styles */
    .comments-section {
      width: 70%;
      margin: 80px auto;
      padding: 35px 45px;
      border-radius: 25px;
      background: rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(25px);
      -webkit-backdrop-filter: blur(25px);
      border: 1px solid rgba(255, 255, 255, 0.25);
      color: white;
      font-family: 'Dongle', sans-serif;
      box-shadow: 0 10px 35px rgba(0, 0, 0, 0.2);
    }

    .comments-section h2 {
      font-size: 3em;
      margin-bottom: 10px;
      font-weight: 700;
      text-align: left;
      color: #fff;
    }

    /* Filter Bar */
    .filter-bar {
      display: flex;
      gap: 10px;
      margin-bottom: 20px;
    }

    .filter-bar button {
      background: rgba(255, 255, 255, 0.15);
      border: none;
      color: #fff;
      padding: 8px 16px;
      border-radius: 15px;
      cursor: pointer;
      font-size: 1.6em;
      transition: 0.3s;
    }

    .filter-bar button:hover,
    .filter-bar button.active {
      background: rgba(255, 215, 0, 0.4);
      color: black;
    }

    /* Form */
    .comment-form input,
    .comment-form textarea {
      width: 100%;
      padding: 12px;
      border-radius: 12px;
      border: none;
      margin-bottom: 15px;
      font-size: 2.1em;
      background: rgba(255, 255, 255, 0.05);
      color: white;
      font-family: 'Dongle', sans-serif;
    }

    .comment-form textarea {
      resize: vertical;
      height: 100px;
    }

    .comment-form .star-rating {
      display: flex;
      gap: 5px;
      margin-bottom: 10px;
    }

    .star-rating i {
      font-size: 2.3em;
      color: rgba(255, 255, 255, 0.4);
      cursor: pointer;
      transition: color 0.2s;
    }

    .star-rating i.active {
      color: gold;
    }

    .comment-form button {
      background: rgba(255, 255, 255, 0.2);
      border: none;
      color: white;
      padding: 10px 25px;
      border-radius: 20px;
      font-size: 2em;
      cursor: pointer;
      transition: 0.3s;
    }

    .comment-form button:hover {
      background: rgba(255, 255, 255, 0.4);
    }

    /* Individual Comment */
    .comment {
      background: rgba(255, 255, 255, 0.05);
      padding: 15px 20px;
      border-radius: 20px;
      margin-top: 20px;
      display: flex;
      gap: 15px;
      align-items: flex-start;
    }

    .comment .avatar {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.2);
      flex-shrink: 0;
    }

    .comment .content {
      flex: 1;
    }

    .comment strong {
      font-size: 2.2em;
      display: block;
    }

    .comment .rating {
      color: gold;
      font-size: 1.8em;
    }

    .comment p {
      font-size: 2.2em;
      margin: 5px 0;
      color: #f0f0f0;
    }

    .comment small {
      font-size: 1.3em;
      color: rgba(255, 255, 255, 0.6);
    }
  </style>

  <div class="place-container">
    <?php
    if ($row = $result->fetch_assoc()) {
      $placeName = htmlspecialchars($row['place_name']);
      $description = $row['place_full_description'];
      $lat = htmlspecialchars($row['latitude']);
      $lng = htmlspecialchars($row['longitude']);
      $mapUrl = "https://www.google.com/maps?q={$lat},{$lng}";

      $quoteLine = "";

      // Find headline or description
      if (preg_match('/^\s*(?:\*\*{1,2}|###|\*\*\*)\s*(.+?)(\*\*)?\s*$/m', $description, $matches)) {
        $quoteLine = $matches[1];
        $description = preg_replace('/^\s*(?:\*\*{1,2}|###|\*\*\*)\s*.+?(\*\*)?\s*$/m', '', $description, 1);
      } else if (preg_match('/^(.+?[.!?])\s/', $description, $matches)) {
        $quoteLine = $matches[1];
        $description = substr($description, strlen($quoteLine));
      }

      if (!empty($quoteLine)) {
        $quoteLine = str_replace(":", "", $quoteLine);
        $quoteLine = trim($quoteLine);
        $quoteLine = htmlspecialchars($quoteLine);
        $quoteLine = '"' . $quoteLine . '"';
      }

      $description = htmlspecialchars(trim($description));

      echo "<h1>{$placeName}</h1>";
      if (!empty($quoteLine))
        echo "<p class='quote-line'>{$quoteLine}</p>";
      echo "<p class='place-description'>{$description}</p>";

      if (!empty($lat) && !empty($lng)) {
        echo "
          <div class='map-wrapper'>
              <div class='map-card'>
                  <iframe 
                      src='https://www.google.com/maps?q={$lat},{$lng}&hl=en&z=15&output=embed' 
                      allowfullscreen 
                      loading='lazy' 
                      referrerpolicy='no-referrer-when-downgrade'>
                  </iframe>
                  <a class='view-map-btn' href='{$mapUrl}' target='_blank'>
                      View on Google Maps
                  </a>

                  <div class='share-links'>
                      <button class='share-btn' onclick=\"copyToClipboard('{$mapUrl}')\">📋 Copy Link</button>
                      <a class='share-btn' href='https://wa.me/?text=Check%20out%20this%20place!%20{$mapUrl}' target='_blank'>💬 WhatsApp</a>
                      <a class='share-btn' href='https://t.me/share/url?url={$mapUrl}&text=Check%20out%20this%20place!' target='_blank'>📢 Telegram</a>
                  </div>
              </div>
          </div>";
      } else {
        echo "<p style='color:#ddd;'>Map data not available for this location.</p>";
      }
    }
    ?>
  </div>

  <!-- =============== COMMENTS SECTION =============== -->
  <style>
    /* Updated Comment Section Styles */
    .comments-section {
      width: 70%;
      margin: 80px auto;
      padding: 35px 45px;
      border-radius: 25px;
      background: rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(25px);
      -webkit-backdrop-filter: blur(25px);
      border: 1px solid rgba(255, 255, 255, 0.25);
      color: white;
      font-family: 'Dongle', sans-serif;
      box-shadow: 0 10px 35px rgba(0, 0, 0, 0.2);
    }

    .comments-section h2 {
      font-size: 3em;
      margin-bottom: 10px;
      font-weight: 700;
      text-align: left;
      color: #fff;
    }

    /* Filter Bar */
    .filter-bar {
      display: flex;
      gap: 10px;
      margin-bottom: 20px;
    }

    .filter-bar button {
      background: rgba(255, 255, 255, 0.15);
      border: none;
      color: #fff;
      padding: 8px 16px;
      border-radius: 15px;
      cursor: pointer;
      font-size: 1.6em;
      transition: 0.3s;
    }

    .filter-bar button:hover,
    .filter-bar button.active {
      background: rgba(255, 215, 0, 0.4);
      color: black;
    }

    /* Form */
    .comment-form input,
    .comment-form textarea {
      width: 100%;
      padding: 12px;
      border-radius: 12px;
      border: none;
      margin-bottom: 15px;
      font-size: 2.1em;
      background: rgba(255, 255, 255, 0.05);
      color: white;
      font-family: 'Dongle', sans-serif;
    }

    .comment-form textarea {
      resize: vertical;
      height: 100px;
    }

    .comment-form .star-rating {
      display: flex;
      gap: 5px;
      margin-bottom: 10px;
    }

    .star-rating i {
      font-size: 2.3em;
      color: rgba(255, 255, 255, 0.4);
      cursor: pointer;
      transition: color 0.2s;
    }

    .star-rating i.active {
      color: gold;
    }

    .comment-form button {
      background: rgba(255, 255, 255, 0.2);
      border: none;
      color: white;
      padding: 10px 25px;
      border-radius: 20px;
      font-size: 2em;
      cursor: pointer;
      transition: 0.3s;
    }

    .comment-form button:hover {
      background: rgba(255, 255, 255, 0.4);
    }

    /* Individual Comment */
    .comment {
      background: rgba(255, 255, 255, 0.05);
      padding: 15px 20px;
      border-radius: 20px;
      margin-top: 20px;
      display: flex;
      gap: 15px;
      align-items: flex-start;
    }

    .comment .avatar {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.2);
      flex-shrink: 0;
    }

    .comment .content {
      flex: 1;
    }

    .comment strong {
      font-size: 2.2em;
      display: block;
    }

    .comment .rating {
      color: gold;
      font-size: 1.8em;
    }

    .comment p {
      font-size: 2.2em;
      margin: 5px 0;
      color: #f0f0f0;
    }

    .comment small {
      font-size: 1.3em;
      color: rgba(255, 255, 255, 0.6);
    }

    /* =============== BACK TO TOP BUTTON STYLE =============== */
    #backToTop {
      position: fixed;
      bottom: 40px;
      right: 40px;
      background: rgba(255, 255, 255, 0.15);
      backdrop-filter: blur(15px);
      -webkit-backdrop-filter: blur(15px);
      color: white;
      border: none;
      font-size: 1.8em;
      padding: 10px 15px;
      border-radius: 50%;
      cursor: pointer;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
      transition: opacity 0.6s ease, transform 0.4s ease;
      opacity: 0;
      visibility: hidden;
      z-index: 999;
    }

    #backToTop.show {
      opacity: 1;
      visibility: visible;
      transform: translateY(0);
    }

    #backToTop.hide {
      opacity: 0;
      visibility: hidden;
      transform: translateY(20px);
    }

    #backToTop:hover {
      background: rgba(255, 215, 0, 0.4);
      color: black;
      transform: scale(1.1);
    }
  </style>

  <div class="comments-section">
    <h2>Comments & Ratings</h2>

    <!-- Filter -->
    <div class="filter-bar">
      <button class="filter-btn active" data-stars="all">All</button>
      <button class="filter-btn" data-stars="5">5★</button>
      <button class="filter-btn" data-stars="4">4★</button>
      <button class="filter-btn" data-stars="3">3★</button>
      <button class="filter-btn" data-stars="2">2★</button>
      <button class="filter-btn" data-stars="1">1★</button>
    </div>

    <!-- Comment Form -->
    <form action="" method="POST" class="comment-form" id="commentForm">
      <input type="text" name="user_name" placeholder="Your Name" required>
      <textarea name="comment_text" placeholder="Write a comment..." required></textarea>
      <div class="star-rating" id="ratingStars">
        <i data-star="1">★</i>
        <i data-star="2">★</i>
        <i data-star="3">★</i>
        <i data-star="4">★</i>
        <i data-star="5">★</i>
      </div>
      <input type="hidden" name="rating" id="ratingInput">
      <button type="submit" name="submit_comment">Post Comment</button>
    </form>

    <div class="comment-list" id="commentList">
      <?php
      if (isset($_POST['submit_comment'])) {
        $userName = trim($_POST['user_name']);
        $commentText = trim($_POST['comment_text']);
        $rating = isset($_POST['rating']) ? intval($_POST['rating']) : null;

        if (!empty($userName) && !empty($commentText)) {
          $insertSql = "INSERT INTO place_comments (place_id, user_name, comment_text, rating) VALUES (?, ?, ?, ?)";
          $stmtInsert = $conn->prepare($insertSql);
          $stmtInsert->bind_param("issi", $placeID, $userName, $commentText, $rating);
          $stmtInsert->execute();
          echo "<p style='color: lightgreen;'>✅ Comment added successfully!</p>";
        } else {
          echo "<p style='color: red;'>⚠️ Please fill all fields.</p>";
        }
      }

      $commentSql = "SELECT user_name, comment_text, rating, created_at FROM place_comments WHERE place_id = ? ORDER BY created_at DESC";
      $stmtComments = $conn->prepare($commentSql);
      $stmtComments->bind_param("i", $placeID);
      $stmtComments->execute();
      $resultComments = $stmtComments->get_result();

      if ($resultComments->num_rows > 0) {
        while ($c = $resultComments->fetch_assoc()) {
          $stars = str_repeat("★", intval($c['rating'])) . str_repeat("☆", 5 - intval($c['rating']));
          echo "<div class='comment' data-rating='{$c['rating']}'>
                        <div class='avatar'></div>
                        <div class='content'>
                          <strong>" . htmlspecialchars($c['user_name']) . "</strong>
                          <div class='rating'>{$stars}</div>
                          <p>" . nl2br(htmlspecialchars($c['comment_text'])) . "</p>
                          <small>Posted on " . $c['created_at'] . "</small>
                        </div>
                      </div>";
        }
      } else {
        echo "<p>No comments yet. Be the first to share your thoughts!</p>";
      }
      ?>
    </div>
  </div>
  <!-- =============== BACK TO TOP BUTTON =============== -->
  <button id="backToTop" title="Go to top">🔝</button>

  <script>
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
  </script>

  <script>
    function copyToClipboard(text) {
      navigator.clipboard.writeText(text)
        .then(() => alert("✅ Link copied to clipboard!"))
        .catch(err => {
          console.error("Error copying link: ", err);
          alert("❌ Failed to copy link.");
        });
    }
  </script>

  <?php
  include 'includes/footer.php';
  $stmt->close();
  $conn->close();
  ?>