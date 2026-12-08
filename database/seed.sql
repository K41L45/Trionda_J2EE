-- Fictional fixtures for the Trionda portfolio demo.
-- Run once in a fresh demo database after schema.sql.
-- Customer accounts are created through the registration page.

START TRANSACTION;

INSERT INTO wc_match
    (match_id, home_team, away_team, match_date, venue, host_city, group_name, status)
VALUES
    (1, 'Argentina', 'Algeria', TIMESTAMP(CURRENT_DATE + INTERVAL 14 DAY, '18:00:00'),
     'Demo Arena', 'Kansas City', 'J', 'OPEN'),
    (2, 'Mexico', 'Belgium', TIMESTAMP(CURRENT_DATE + INTERVAL 21 DAY, '15:00:00'),
     'Demo Park', 'Mexico City', 'A', 'OPEN');

INSERT INTO ticket_category
    (match_id, category_name, price, total_quota, remaining_quota)
VALUES
    (1, 'REGULAR', 120.00, 100, 100),
    (1, 'VIP',     240.00,  20,  20),
    (2, 'REGULAR',  90.00,  80,  80),
    (2, 'VIP',     180.00,  16,  16);

COMMIT;
