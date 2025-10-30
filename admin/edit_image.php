<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include '../includes/db_connect.php';

$image_id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($image_id <= 0) {
    echo "<p style='color:#FFD700;'>Invalid image ID.</p>";
    include 'includes/admin_footer.php';
    exit;
}

// Fetch existing image data
$stmt = $conn->prepare("SELECT * FROM place_images WHERE image_id = ?");
$stmt->bind_param("i", $image_id);
$stmt->execute();
$result = $stmt->get_result();
$image = $result->fetch_assoc();

if (!$image) {
    echo "<p style='color:#FFD700;'>Image not found.</p>";
    include 'includes/admin_footer.php';
    exit;
}

// Fetch places & districts for dropdowns
$places = $conn->query("SELECT place_id, place_name FROM place ORDER BY place_name ASC");
$districts = $conn->query("SELECT district_id, name FROM district ORDER BY name ASC");

// Handle form submission
if (isset($_POST['save'])) {
    $place_id = intval($_POST['place_id']);
    $district_id = intval($_POST['district_id']);
    $caption = trim($_POST['caption']);
    $image_path = $image['image_path'];

    if (!empty($_FILES['image']['name'])) {
        $target_dir = "../uploads/";
        if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);
        $new_path = $target_dir . basename($_FILES["image"]["name"]);
        move_uploaded_file($_FILES["image"]["tmp_name"], $new_path);
        $image_path = "uploads/" . basename($_FILES["image"]["name"]);
    }

    $stmt = $conn->prepare("UPDATE place_images SET place_id=?, district_id=?, image_path=?, caption=? WHERE image_id=?");
    $stmt->bind_param("iissi", $place_id, $district_id, $image_path, $caption, $image_id);
    $stmt->execute();

    header("Location: manage_images.php");
    exit;
}
?>

<div class="admin-content">
    <h1>Edit Image</h1>

    <form method="POST" enctype="multipart/form-data" class="upload-form">
        <label>Place</label>
        <select name="place_id" required>
            <?php while ($p = $places->fetch_assoc()): ?>
                <option value="<?= $p['place_id'] ?>" <?= ($p['place_id'] == $image['place_id']) ? 'selected' : '' ?>>
                    <?= htmlspecialchars($p['place_name']) ?>
                </option>
            <?php endwhile; ?>
        </select>

        <label>District</label>
        <select name="district_id" required>
            <?php while ($d = $districts->fetch_assoc()): ?>
                <option value="<?= $d['district_id'] ?>" <?= ($d['district_id'] == $image['district_id']) ? 'selected' : '' ?>>
                    <?= htmlspecialchars($d['name']) ?>
                </option>
            <?php endwhile; ?>
        </select>

        <label>Current Image</label>
        <?php if (!empty($image['image_path']) && file_exists("../" . $image['image_path'])): ?>
            <img src="../<?= htmlspecialchars($image['image_path']) ?>" 
                 style="width:150px; height:100px; object-fit:cover; border-radius:6px; display:block; margin-bottom:10px;">
        <?php else: ?>
            <span style="color:#999;">No image available</span>
        <?php endif; ?>

        <label>Replace Image</label>
        <input type="file" name="image" accept="image/*">

        <label>Caption</label>
        <input type="text" name="caption" value="<?= htmlspecialchars($image['caption']) ?>" placeholder="Caption (optional)">

        <button type="submit" name="save" class="btn-add">💾 Save Changes</button>
        <a href="manage_images.php" class="btn-delete" style="text-decoration:none; display:inline-block; margin-left:10px;">Cancel</a>
    </form>
</div>
<style>
    .upload-form {
        display: flex;
        flex-direction: column;
        gap: 10px;
        background: #1f1f1f;
        padding: 20px;
        border-radius: 10px;
    }

    .upload-form select,
    .upload-form input,
    .upload-form textarea {
        background: #2a2a2a;
        color: white;
        border: 1px solid #333;
        padding: 10px;
        border-radius: 6px;
    }

    .upload-form button.btn-add {
        background: #2e7d32;
        color: white;
        padding: 10px 16px;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        transition: 0.3s;
    }

    .upload-form button.btn-add:hover {
        background: #388e3c;
    }
    </style>

<?php include 'includes/admin_footer.php'; ?>
