CREATE TABLE geo_locations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    location GEOMETRY(POINT, 4326),
    address VARCHAR(255)
);

INSERT INTO geo_locations (name, location, address)
VALUES 
    ('Location 1', ST_GeomFromText('POINT(40.7128 -74.0060)', 4326), 'New York'),
    ('Location 2', ST_GeomFromText('POINT(34.0522 -118.2437)', 4326), 'Los Angeles'),
    ('Location 3', ST_GeomFromText('POINT(51.5074 -0.1278)', 4326), 'London'),
    ('Location 4', ST_GeomFromText('POINT(48.8566 2.3522)', 4326), 'Paris'),
    ('Location 5', ST_GeomFromText('POINT(37.7749 -122.4194)', 4326), 'San Francisco');

CREATE INDEX idx_geo_locations_location ON geo_locations USING GIST (location);

SELECT id, name, ST_AsText(location) AS location, address
FROM geo_locations
WHERE ST_DWithin(location, ST_GeomFromText('POINT(40.7128 -74.0060)', 4326), 1000);

SELECT id, name, ST_AsText(location) AS location, address
FROM geo_locations
WHERE ST_Contains(ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326), location);

CREATE TABLE geo_polygons (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    polygon GEOMETRY(POLYGON, 4326)
);

INSERT INTO geo_polygons (name, polygon)
VALUES 
    ('Polygon 1', ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326)),
    ('Polygon 2', ST_GeomFromText('POLYGON((34.0522 -118.2437, 34.0622 -118.2437, 34.0622 -118.2537, 34.0522 -118.2537, 34.0522 -118.2437))', 4326));

CREATE INDEX idx_geo_polygons_polygon ON geo_polygons USING GIST (polygon);

SELECT id, name, ST_AsText(polygon) AS polygon
FROM geo_polygons
WHERE ST_Contains(polygon, ST_GeomFromText('POINT(40.7128 -74.0060)', 4326));

SELECT id, name, ST_AsText(location) AS location, address
FROM geo_locations
WHERE ST_Within(location, (SELECT polygon FROM geo_polygons WHERE id = 1));

SELECT id, name, ST_AsText(polygon) AS polygon
FROM geo_polygons
WHERE ST_Intersects(polygon, ST_GeomFromText('POINT(40.7128 -74.0060)', 4326));

SELECT ST_Distance(ST_GeomFromText('POINT(40.7128 -74.0060)', 4326), ST_GeomFromText('POINT(34.0522 -118.2437)', 4326));

SELECT ST_Area(ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326));

SELECT ST_Length(ST_GeomFromText('LINESTRING(40.7128 -74.0060, 40.7238 -74.0060)', 4326));

SELECT ST_Centroid(ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326));

SELECT ST_Envelope(ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326));

SELECT ST_Boundary(ST_GeomFromText('POLYGON((40.7128 -74.0060, 40.7238 -74.0060, 40.7238 -73.9960, 40.7128 -73.9960, 40.7128 -74.0060))', 4326));