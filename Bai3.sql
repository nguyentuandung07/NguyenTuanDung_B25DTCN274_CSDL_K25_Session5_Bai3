CREATE DATABASE BAI3;

USE BAI3;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    name VARCHAR(255),
    status VARCHAR(20),
    trust_score INT CHECK (
        trust_score >= 0
        AND trust_score <= 100
    ),
    distance_km FLOAT
);

SELECT *
FROM Drivers
WHERE
    status = 'AVAILABLE'
    AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;