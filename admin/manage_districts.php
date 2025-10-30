<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include 'includes/db_connect.php';

// Handle Add/Edit
if (isset($_POST['save'])) {
    $name = trim($_POST['name']);
    $description = trim($_POST['description']);
    $id = isset($_POST['id']) ? intval($_POST['id']) : 0;

    if ($id > 0) {
        $stmt = $conn->prepare("UPDATE district SET name=?, description=? WHERE district_id=?");
        $stmt->bind_param("ssi", $name, $description, $id);
        $stmt->execute();
    } else {
        $stmt = $conn->prepare("INSERT INTO district (name, description) VALUES (?, ?)");
        $stmt->bind_param("ss", $name, $description);
        $stmt->execute();
    }
    header("Location: manage_districts.php");
    exit;
}

// Handle Delete
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    $conn->query("DELETE FROM district WHERE district_id = $id");
    header("Location: manage_districts.php");
    exit;
}

// Fetch districts
$result = $conn->query("SELECT * FROM district ORDER BY name ASC");
?>

<div class="admin-content">
    <section class="admin-slider">
        <div class="slider-content">
            <h1>Manage Districts</h1>
            <p>Add, edit, or delete districts for the travel guide.</p>
        </div>
    </section>

    <div class="container">
        <!-- ======= Add/Edit Form ======= -->
        <form method="POST" class="admin-form">
            <input type="hidden" name="id" id="districtId">
            <input type="text" name="name" id="districtName" placeholder="District Name" required>
            <textarea name="description" id="districtDescription" placeholder="Description" required></textarea>
            <button type="submit" name="save" class="btn-save">💾 Save</button>
        </form>

        <!-- ======= District Table ======= -->
        <table class="admin-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php if ($result->num_rows > 0): ?>
                    <?php while ($row = $result->fetch_assoc()): ?>
                        <tr>
                            <td><?= $row['district_id'] ?></td>
                            <td><?= htmlspecialchars($row['name']) ?></td>
                            <td><?= htmlspecialchars($row['description']) ?></td>
                            <td>
                                <button class="btn-edit" 
                                    data-id="<?= $row['district_id'] ?>"
                                    data-name="<?= htmlspecialchars($row['name']) ?>"
                                    data-description="<?= htmlspecialchars($row['description']) ?>">✏️ Edit</button>
                                <a href="?delete=<?= $row['district_id'] ?>" 
                                   class="btn-delete" 
                                   onclick="return confirm('Are you sure?')">🗑️ Delete</a>
                            </td>
                        </tr>
                    <?php endwhile; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="4" style="text-align:center; color:#FFD700;">No districts found!</td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</div>

<script>
document.querySelectorAll('.btn-edit').forEach(btn => {
    btn.addEventListener('click', () => {
        document.getElementById('districtId').value = btn.dataset.id;
        document.getElementById('districtName').value = btn.dataset.name;
        document.getElementById('districtDescription').value = btn.dataset.description;
        window.scrollTo({ top: 0, behavior: 'smooth' });
    });
});
</script>

<style>
/* Container */
.admin-content .container {
    padding: 20px;
}

/* Form styling */
.admin-form {
    background: #1f1f1f;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 30px;
}

.admin-form input[type="text"],
.admin-form textarea {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border-radius: 6px;
    border: none;
    background: #2b2b2b;
    color: white;
    resize: vertical;
}

.admin-form button.btn-save {
    background: #4caf50;
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

.admin-form button.btn-save:hover {
    background: #45a049;
}

/* Table styling */
.admin-table {
    width: 100%;
    border-collapse: collapse;
    background: #1f1f1f;
    border-radius: 8px;
    overflow: hidden;
}

.admin-table th, .admin-table td {
    padding: 12px;
    text-align: left;
    border-bottom: 1px solid #555;
}

.admin-table th {
    background: #2b2b2b;
}

.admin-table tr:hover {
    background: #2a2a2a;
}

/* Edit/Delete buttons */
.btn-edit, .btn-delete {
    padding: 5px 10px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
    margin-right: 5px;
}

.btn-edit {
    background: #2196f3;
    color: white;
    border: none;
    cursor: pointer;
    transition: 0.3s;
}

.btn-edit:hover {
    background: #0b7dda;
}

.btn-delete {
    background: #ff4d4d;
    color: white;
    border: none;
    cursor: pointer;
    transition: 0.3s;
}

.btn-delete:hover {
    background: #ff0000;
}

/* Slider panel */
.admin-slider {
    background: #2b2b2b;
    padding: 20px;
    margin-bottom: 20px;
    border-radius: 10px;
}

.admin-slider h1 {
    margin: 0;
    color: #FFD700;
}

.admin-slider p {
    color: #ccc;
}
</style>

<?php include 'includes/admin_footer.php'; ?>
