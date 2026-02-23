
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    Name NVARCHAR(100),
    Price DECIMAL(10, 2),
    Description NVARCHAR(MAX),
    ImageURL NVARCHAR(MAX)
);


INSERT INTO Products (ProductID, Name, Price, Description, ImageURL) VALUES 
(1, 'AirPods Pro', 249, 'Active Noise Cancellation and adaptive transparency.', 'https://stairpodsphotos.blob.core.windows.net/airpod-images/airpods-pro.jpg'),
(2, 'AirPods Max', 549, 'High-fidelity audio with active noise cancellation.', 'https://stairpodsphotos.blob.core.windows.net/airpod-images/airpods-max.jpg'),
(3, 'AirPods (3rd Gen)', 179, 'Spatial audio with dynamic head tracking.', 'https://stairpodsphotos.blob.core.windows.net/airpod-images/airpod 3gen.jpg');