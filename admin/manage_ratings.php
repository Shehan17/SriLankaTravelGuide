<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include '../includes/db_connect.php';

// Fetch all comments directly
$query = $conn->prepare("
    SELECT comment_id, place_id, user_id, user_name, user_profile_pic, comment_text, rating, created_at
    FROM place_comments
    ORDER BY created_at DESC
");

// Check if query is valid
if (!$query) {
    die("SQL Prepare Failed: " . $conn->error);
}

$query->execute();
$result = $query->get_result();
?>

<div class="admin-content">
    <section class="admin-slider">
        <div class="slider-content">
            <h1>Manage Comments</h1>
            <p>View, delete, or hide user comments on places.</p>
        </div>
    </section>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Place ID</th>
                <th>User ID</th>
                <th>User</th>
                <th>Comment</th>
                <th>Rating</th>
                <th>Date</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <?php if ($result->num_rows > 0): ?>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td><?= $row['comment_id'] ?></td>
                        <td><?= $row['place_id'] ?></td>
                        <td><?= $row['user_id'] ?></td>
                        <td>
                            <img src="<?= htmlspecialchars($row['user_profile_pic'] ?: 'assets/img/icon/default_user.png') ?>" 
                                 alt="Profile" class="profile-pic-small">
                            <?= htmlspecialchars($row['user_name']) ?>
                        </td>
                        <td><?= htmlspecialchars($row['comment_text']) ?></td>
                        <td>⭐ <?= $row['rating'] ?></td>
                        <td><?= date('Y-m-d H:i', strtotime($row['created_at'])) ?></td>
                        <td>
                            <a href="delete_comment.php?id=<?= $row['comment_id'] ?>" 
                               class="btn-delete"
                               onclick="return confirm('Are you sure you want to delete this comment?')">
                               🗑️ Delete
                            </a>
                        </td>
                    </tr>
                <?php endwhile; ?>
            <?php else: ?>
                <tr>
                    <td colspan="8" style="text-align:center; color:#FFD700;">
                        No comments found!
                    </td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>
</div>

<style>
.profile-pic-small {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    object-fit: cover;
    vertical-align: middle;
    margin-right: 8px;
}

.btn-delete {
    background: #ff4d4d;
    color: white;
    padding: 5px 10px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
    transition: background 0.3s;
}
.btn-delete:hover {
    background: #ff0000;
}
</style>

<?php include 'includes/admin_footer.php'; ?>
