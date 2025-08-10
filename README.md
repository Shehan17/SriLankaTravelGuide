# **Sri Lanka Travel Guide**

## **Project Overview**

The Sri Lanka Travel Guide is a dynamic, user-friendly website designed to promote tourism across the island. It provides an interactive platform for users to explore Sri Lanka's 25 districts, discover popular tourist attractions, view detailed descriptions, images, and average ratings for destinations, and submit their own user ratings.  
This project aims to combine rich visuals, smart filtering, and user interaction to enhance how tourists plan their journeys across Sri Lanka.

## **Key Features**

* **Interactive Homepage Map**: A clickable map of Sri Lanka allowing users to explore tourist attractions by district with hover tooltips and a mobile-friendly layout.  
* **District Pages**: Displays all tourist spots within a selected district, including place names, images, short descriptions, and ratings. Each entry is clickable for more details.  
* **Place Details Pages**: Provides full descriptions, a rich gallery of images, visitor information (entry fee, best visiting time), and a 1-5 star rating system for each destination.  
* **User Rating System**: Allows users to submit their ratings for visited locations, contributing to the overall average rating of each place.

## **System Architecture**

The system follows a traditional web application architecture:

* **User's Browser**: Handles the frontend presentation using HTML, CSS, and JavaScript.  
* **PHP Server**: Manages the backend logic and processes data requests.  
* **MySQL Database**: Stores all critical project data, including district information, place details, image paths, and user ratings.

### **Technology Stack**

* **Frontend**: HTML5, CSS3, JavaScript  
* **Backend**: PHP  
* **Database**: MySQL  
* **Hosting (Local Development)**: XAMPP/Apache

## **Database Schema**

The database is structured with the following key tables:

* **districts**: Stores information about the 25 districts (name, description, coordinates).  
* **places**: Stores tourist spots, linked to their respective districts.  
* **place\_images**: Stores image paths associated with each tourist place.  
* **ratings**: Stores user-submitted ratings for each place (1-5 stars).

## **Workflow Example**

1. A user opens the homepage, and the interactive map of Sri Lanka loads.  
2. The user clicks on a district (e.g., "Galle").  
3. The district.php page loads, displaying a list of tourist places in Galle.  
4. The user clicks on a specific place (e.g., "Galle Fort").  
5. The full place\_detail\_page.php loads, showing a detailed description, images, and the option to rate the location.  
6. The user submits a rating (e.g., ★★★★☆), which is then saved in the database.