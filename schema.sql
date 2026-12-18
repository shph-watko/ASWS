CREATE TABLE IF NOT EXISTS profiles (device_id TEXT PRIMARY KEY, exp INTEGER NOT NULL DEFAULT 0, level INTEGER NOT NULL DEFAULT 1, total_scans INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS scans (id INTEGER PRIMARY KEY AUTOINCREMENT, device_id TEXT NOT NULL, item_name TEXT NOT NULL, category TEXT NOT NULL, confidence REAL NOT NULL DEFAULT 0, advice TEXT, image_data TEXT, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE INDEX IF NOT EXISTS idx_scans_device_created ON scans(device_id, created_at DESC);
CREATE TABLE IF NOT EXISTS missions (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, description TEXT NOT NULL DEFAULT '', mission_type TEXT NOT NULL DEFAULT 'scan_count', target INTEGER NOT NULL DEFAULT 1, exp_reward INTEGER NOT NULL DEFAULT 10, active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS mission_claims (id INTEGER PRIMARY KEY AUTOINCREMENT, device_id TEXT NOT NULL, mission_id INTEGER NOT NULL, claimed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, UNIQUE(device_id, mission_id));
CREATE TABLE IF NOT EXISTS waste_items (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, category TEXT NOT NULL, description TEXT NOT NULL DEFAULT '', advice TEXT NOT NULL DEFAULT '', keywords TEXT NOT NULL DEFAULT '', created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS knowledge (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, body TEXT NOT NULL, category TEXT NOT NULL DEFAULT 'general', active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS app_settings (key TEXT PRIMARY KEY, value TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS login_attempts (id INTEGER PRIMARY KEY AUTOINCREMENT, ip TEXT NOT NULL, attempted_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, success INTEGER NOT NULL DEFAULT 0);

-- Initial sample missions (idempotent)
INSERT INTO missions (title, description, mission_type, target, exp_reward)
SELECT 'เริ่มต้นรักษ์โลก','สแกนขยะให้ครบ 1 ครั้ง','scan_count',1,20
WHERE NOT EXISTS (SELECT 1 FROM missions WHERE title='เริ่มต้นรักษ์โลก');
INSERT INTO missions (title, description, mission_type, target, exp_reward)
SELECT 'นักคัดแยกมือใหม่','สแกนขยะให้ครบ 5 ครั้ง','scan_count',5,50
WHERE NOT EXISTS (SELECT 1 FROM missions WHERE title='นักคัดแยกมือใหม่');
INSERT INTO missions (title, description, mission_type, target, exp_reward)
SELECT 'แยกให้ถูกประเภท','สแกนขยะให้ครบ 4 ประเภท','category_count',4,80
WHERE NOT EXISTS (SELECT 1 FROM missions WHERE title='แยกให้ถูกประเภท');
INSERT INTO missions (title, description, mission_type, target, exp_reward)
SELECT 'รักษ์โลกต่อเนื่อง','สแกนขยะ 3 วัน','streak',3,100
WHERE NOT EXISTS (SELECT 1 FROM missions WHERE title='รักษ์โลกต่อเนื่อง');

-- Initial waste reference records (idempotent)
INSERT INTO waste_items (name,category,description,advice,keywords)
SELECT 'เศษอาหาร','organic','เศษอาหาร ผัก ผลไม้ และอาหารเหลือ','แยกเศษอาหารออกจากบรรจุภัณฑ์ เพื่อนำไปทำปุ๋ยหมัก','เศษอาหาร,ผัก,ผลไม้,เปลือกผลไม้'
WHERE NOT EXISTS (SELECT 1 FROM waste_items WHERE name='เศษอาหาร');
INSERT INTO waste_items (name,category,description,advice,keywords)
SELECT 'ขวดพลาสติก PET','recycle','ขวดน้ำดื่มพลาสติกที่สะอาด','เทน้ำออก ล้างคราบ และปล่อยให้แห้งก่อนทิ้ง','ขวดพลาสติก,ขวดน้ำ,PET'
WHERE NOT EXISTS (SELECT 1 FROM waste_items WHERE name='ขวดพลาสติก PET');
INSERT INTO waste_items (name,category,description,advice,keywords)
SELECT 'ถ่านไฟฉาย','hazardous','ถ่านไฟฉายและแบตเตอรี่ใช้แล้ว','ห้ามทิ้งรวมกับขยะทั่วไป ให้นำส่งจุดรับขยะอันตราย','ถ่าน,แบตเตอรี่,ถ่านไฟฉาย'
WHERE NOT EXISTS (SELECT 1 FROM waste_items WHERE name='ถ่านไฟฉาย');
INSERT INTO waste_items (name,category,description,advice,keywords)
SELECT 'ซองขนม','general','ซองขนมและบรรจุภัณฑ์หลายชั้นที่เปื้อนอาหาร','รวบรวมทิ้งลงถังขยะทั่วไป','ซองขนม,ซองบะหมี่,โฟมเปื้อนอาหาร'
WHERE NOT EXISTS (SELECT 1 FROM waste_items WHERE name='ซองขนม');

-- Initial knowledge articles (idempotent)
INSERT INTO knowledge(title,body,category)
SELECT 'แยกขยะอินทรีย์อย่างไร','ขยะอินทรีย์ เช่น เศษอาหาร ผัก ผลไม้ ใบไม้ สามารถนำไปทำปุ๋ยหมักได้ ควรแยกออกจากบรรจุภัณฑ์ก่อนทิ้ง','organic'
WHERE NOT EXISTS (SELECT 1 FROM knowledge WHERE title='แยกขยะอินทรีย์อย่างไร');
INSERT INTO knowledge(title,body,category)
SELECT 'เตรียมขยะรีไซเคิลก่อนทิ้ง','เทของเหลว ล้างคราบสกปรก และปล่อยให้แห้งก่อนนำไปทิ้งในถังสีเหลือง','recycle'
WHERE NOT EXISTS (SELECT 1 FROM knowledge WHERE title='เตรียมขยะรีไซเคิลก่อนทิ้ง');
INSERT INTO knowledge(title,body,category)
SELECT 'ขยะอันตรายต้องแยกเป็นพิเศษ','ถ่านไฟฉาย แบตเตอรี่ หลอดไฟ และสารเคมี ต้องแยกส่งจุดรับกำจัดเฉพาะ ห้ามทิ้งปะปนกับขยะทั่วไป','hazardous'
WHERE NOT EXISTS (SELECT 1 FROM knowledge WHERE title='ขยะอันตรายต้องแยกเป็นพิเศษ');
INSERT INTO knowledge(title,body,category)
SELECT 'ขยะทั่วไปมีอะไรบ้าง','ขยะที่ย่อยสลายยากหรือไม่คุ้มค่ารีไซเคิล เช่น ซองขนม ถุงพลาสติกเปื้อนอาหาร และกล่องโฟมเปื้อนอาหาร','general'
WHERE NOT EXISTS (SELECT 1 FROM knowledge WHERE title='ขยะทั่วไปมีอะไรบ้าง');
