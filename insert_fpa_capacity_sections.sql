-- Insert capacity sections for FPA area (area_id = 2)
-- Based on layout data sections with section_mode: "capacity_only"

INSERT INTO parking_section (
  parking_area_id, 
  section_name, 
  vehicle_type, 
  capacity, 
  section_mode, 
  status,
  parked_count,
  reserved_count,
  created_at,
  updated_at
) VALUES 
-- Section E: capacity 15, motorcycle
(2, 'E', 'motorcycle', 15, 'capacity_only', 'available', 0, 0, NOW(), NOW()),

-- Section I: capacity 10, motorcycle  
(2, 'I', 'motorcycle', 10, 'capacity_only', 'available', 0, 0, NOW(), NOW()),

-- Section SD: capacity 25, motorcycle
(2, 'SD', 'motorcycle', 25, 'capacity_only', 'available', 0, 0, NOW(), NOW());

-- Verify the insert
SELECT * FROM parking_section WHERE parking_area_id = 2 ORDER BY section_name;
