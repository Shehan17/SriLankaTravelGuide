<?php
include 'includes/db_connect.php';
include 'includes/header.php';
?>
<link rel="stylesheet" href="assets/css/place.css">
<link rel="stylesheet" href="assets/css/comments.css">

<?php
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
              </div>
          </div>";
    } else {
      echo "<p style='color:#ddd;'>Map data not available for this location.</p>";
    }
  }
  ?>
</div>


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
<button id="backToTop">
    <img src="assets/back_to_the_top.png" alt="Back to Top" />
</button>

<script src="assets/js/place.js"></script>
<?php
include 'includes/footer.php';
$stmt->close();
$conn->close();
?>