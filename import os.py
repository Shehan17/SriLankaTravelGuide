import os
from PIL import Image

# Folder containing your images
image_folder = r"D:\github_project\SriLankaTravelGuide\img"

# Maximum width
max_width = 1200

# Loop through all files
for filename in os.listdir(image_folder):
    if filename.lower().endswith((".jpg", ".jpeg", ".png")):
        filepath = os.path.join(image_folder, filename)
        
        # Open the image
        with Image.open(filepath) as img:
            width, height = img.size
            
            # Only resize if width is bigger than max_width
            if width > max_width:
                ratio = max_width / width
                new_height = int(height * ratio)
                
                # Resize with high-quality filter
                img = img.resize((max_width, new_height), Image.LANCZOS)
                
                # Save (overwrite) with good quality
                img.save(filepath, quality=85)
                print(f"Resized {filename} to {max_width}x{new_height}")

print("Done!")
