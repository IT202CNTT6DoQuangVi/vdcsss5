CREATE DATABASE DeliverySystem;
USE DeliverySystem;

CREATE TABLE Drivers (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL 
	CHECK (status IN ('AVAILABLE', 'BUSY', 'OFFLINE')),
    trust_score INT NOT NULL CHECK (trust_score BETWEEN 0 AND 100),
    distance_km DECIMAL(5,2) NOT NULL CHECK (distance_km >= 0)
);

INSERT INTO Drivers (name, status, trust_score, distance_km) VALUES
('An', 'AVAILABLE', 90, 1.5),
('Bình', 'AVAILABLE', 85, 1.5),
('Cường', 'AVAILABLE', 70, 0.8),
('Dũng', 'BUSY', 95, 1.0),
('Em', 'AVAILABLE', 88, 2.0),
('Hà', 'AVAILABLE', 92, 0.8),
('Khanh', 'OFFLINE', 99, 0.5);

SET @min_trust_score = -10;

SET @min_trust_score = 
    CASE 
        WHEN @min_trust_score < 0 THEN 0
        WHEN @min_trust_score > 100 THEN 100
        ELSE @min_trust_score
    END;
    
    
SELECT 
    driver_id,
    name,
    status,
    trust_score,
    distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= @min_trust_score
ORDER BY 
    distance_km ASC,
    trust_score DESC;