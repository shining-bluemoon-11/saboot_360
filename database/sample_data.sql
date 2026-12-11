
INSERT INTO cases
(case_id, case_title, description, created_at, investigator_id)
VALUES
(
    'C001',
    'Mobile Phone Investigation',
    'Sample forensic investigation of a mobile device',
    '2026-12-11 10:00:00',
    'INV001'
);






INSERT INTO evidence
(
    evidence_id,
    case_id,
    evidence_type,
    description,
    file_name,
    file_path,
    collected_at,
    recorded_by,
    sha256_hash,
    blockchain_tx_reference,
    verification_status
)
VALUES
(
    'E001',
    'C001',
    'Image',
    'Sample mobile phone image evidence',
    'mobile_image.jpg',
    'evidence/mobile_image.jpg',
    '2026-12-11 10:30:00',
    'INV001',
    'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',
    NULL,
    'Pending'
);








INSERT INTO detections
(
    evidence_id,
    image_id,
    class_name,
    confidence,
    x_min,
    y_min,
    x_max,
    y_max,
    image_width,
    image_height,
    created_at
)
VALUES
(
    'E001',
    'IMG001',
    'Mobile Phone',
    0.98,
    10,
    20,
    300,
    400,
    640,
    480,
    '2026-12-11 10:35:00'
);






INSERT INTO audit_events
(
    case_id,
    evidence_id,
    event_type,
    event_details,
    actor_id,
    created_at
)
VALUES
(
    'C001',
    'E001',
    'Evidence Added',
    'Sample evidence E001 was added to case C001',
    'INV001',
    '2026-12-11 10:40:00'
);
