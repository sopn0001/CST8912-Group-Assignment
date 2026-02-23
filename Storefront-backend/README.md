# Phase 1 (Backend) ☁️

This folder contains the backend and database setup for the AirPods Storefront (Phase 1). 

## 🏗️ Architecture & Core Functions

Here is how the backend components work together:

* **Azure SQL Database (The "Menu"):** Stores all product information (Name, Price, Description) and the URLs pointing to the product images.
* **Azure Blob Storage (The "Photos"):** A public container hosting the actual product images (`.jpg`).
* **Azure Functions / Node.js (The "Bridge"):** An HTTP-triggered API that securely connects to the SQL database, fetches the product data, and serves it as a JSON array to the React frontend.

## 📂 File Structure

Inside the `Storefront-backend/` folder:
* `index.js`: The main application logic. It uses the `mssql` package to execute the `SELECT * FROM Products` query.
* `init-db.sql`: The script I used to create the `Products` table and insert the initial mock data (including Blob URLs).
* `function.json`: Configures the Azure Function to accept HTTP requests.
* `package.json`: Node.js dependencies.

## 🚀 Live API Endpoint

The frontend (built by Ruaa) fetches real-time data from this live endpoint:

* **URL:** `https://airpods-api-v2-gadzg9ezeagge4ev.canadacentral-01.azurewebsites.net/api/GetProducts`
* **Method:** `GET`
* **Note:** CORS has been configured in the Azure Portal to explicitly allow requests from our static web app URL.

## 👥 Team Responsibilities
* **Ruaa:** Built the React UI and handled product image uploads to Blob Storage.
* **Shan:**  Set up the SQL database, built the API bridge, and managed the data records.