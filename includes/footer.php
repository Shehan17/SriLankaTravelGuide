<footer class="site-footer">
    <div class="footer-container">
        <div class="footer-section about">
            <h3>About Us</h3>
            <p>We provide the best travel guides and tips for exploring the world.</p>
        </div>

        <div class="footer-section links">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="index.php">Home</a></li>
                <li><a href="#">Popular Places</a></li>
                <li><a href="about_us.php">Contact</a></li>
                <li><a href="#">Blog</a></li>
            </ul>
        </div>

        <div class="footer-section contact">
            <h3>Contact</h3>
            <p>Email: info@example.com</p>
            <p>Phone: +123 456 7890</p>
        </div>
    </div>

    <div class="footer-bottom">
        &copy; 2025 TravelSpot.lk All rights reserved.
    </div>
</footer>

<script src="assets/js/main.js"></script>

<?php if (basename($_SERVER['PHP_SELF']) == 'index.php'): ?>
    <script src="assets/js//map.js"></script>
<?php endif; ?>

</body>

</html>