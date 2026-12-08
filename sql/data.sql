-- sql/data.sql : jeu de données de test (PostgreSQL)
TRUNCATE loan, book, student, author, category RESTART IDENTITY CASCADE;

-- 5 catégories (ids 1 à 5)
INSERT INTO category (label) VALUES
                                 ('Informatique'), ('Roman'), ('Sciences'), ('Histoire'), ('Économie');

-- 10 auteurs (ids 1 à 10)
INSERT INTO author (last_name, first_name, nationality) VALUES
                                                            ('Hugo', 'Victor', 'France'),
                                                            ('Achebe', 'Chinua', 'Nigéria'),
                                                            ('Bâ', 'Mariama', 'Sénégal'),
                                                            ('Kane', 'Cheikh Hamidou', 'Sénégal'),
                                                            ('Tanenbaum', 'Andrew', 'États-Unis'),
                                                            ('Kernighan', 'Brian', 'Canada'),
                                                            ('Hawking', 'Stephen', 'Royaume-Uni'),
                                                            ('Ki-Zerbo', 'Joseph', 'Burkina Faso'),
                                                            ('Piketty', 'Thomas', 'France'),
                                                            ('Senghor', 'Léopold Sédar', 'Sénégal');

-- 15 étudiants (ids 1 à 15)
INSERT INTO student (student_number, last_name, first_name, email, program, level) VALUES
                                                                                       ('ETU001', 'Diop', 'Aminata', 'aminata.diop@isi.sn', 'Génie Logiciel', 'L3'),
                                                                                       ('ETU002', 'Fall', 'Moussa', 'moussa.fall@isi.sn', 'Génie Logiciel', 'L3'),
                                                                                       ('ETU003', 'Ndiaye', 'Fatou', 'fatou.ndiaye@isi.sn', 'Réseaux', 'L2'),
                                                                                       ('ETU004', 'Sow', 'Ibrahima', 'ibrahima.sow@isi.sn', 'Réseaux', 'L2'),
                                                                                       ('ETU005', 'Sarr', 'Khadija', 'khadija.sarr@isi.sn', 'Informatique de gestion', 'L1'),
                                                                                       ('ETU006', 'Gaye', 'Omar', 'omar.gaye@isi.sn', 'Informatique de gestion', 'L1'),
                                                                                       ('ETU007', 'Ba', 'Awa', 'awa.ba@isi.sn', 'Génie Logiciel', 'M1'),
                                                                                       ('ETU008', 'Cissé', 'Mamadou', 'mamadou.cisse@isi.sn', 'Génie Logiciel', 'M2'),
                                                                                       ('ETU009', 'Thiam', 'Seynabou', 'seynabou.thiam@isi.sn', 'Réseaux', 'M1'),
                                                                                       ('ETU010', 'Mbaye', 'Cheikh', 'cheikh.mbaye@isi.sn', 'Réseaux', 'M2'),
                                                                                       ('ETU011', 'Faye', 'Rokhaya', 'rokhaya.faye@isi.sn', 'Informatique de gestion', 'L3'),
                                                                                       ('ETU012', 'Seck', 'Abdoulaye', 'abdoulaye.seck@isi.sn', 'Génie Logiciel', 'L2'),
                                                                                       ('ETU013', 'Diallo', 'Mariama', 'mariama.diallo@isi.sn', 'Génie Logiciel', 'L3'),
                                                                                       ('ETU014', 'Kane', 'Pape', 'pape.kane@isi.sn', 'Réseaux', 'L1'),
                                                                                       ('ETU015', 'Camara', 'Ndeye', 'ndeye.camara@isi.sn', 'Informatique de gestion', 'L2');

-- 30 livres (ids 1 à 30)
-- colonnes : isbn, title, publication_year, publisher, page_count,
--            total_copies, available_copies, category_id, author_id
INSERT INTO book (isbn, title, publication_year, publisher, page_count, total_copies, available_copies, category_id, author_id) VALUES
                                                                                                                                    ('978-2-00-000001', 'Systèmes d''exploitation modernes', 2015, 'Pearson', 1136, 3, 3, 1, 5),
                                                                                                                                    ('978-2-00-000002', 'Réseaux informatiques', 2011, 'Pearson', 960, 3, 3, 1, 5),
                                                                                                                                    ('978-2-00-000003', 'Architecture des ordinateurs', 2013, 'Pearson', 800, 2, 1, 1, 5),
                                                                                                                                    ('978-2-00-000004', 'Le langage C', 1990, 'Dunod', 288, 3, 3, 1, 6),
                                                                                                                                    ('978-2-00-000005', 'Programmation pratique', 2000, 'Dunod', 320, 2, 1, 1, 6),
                                                                                                                                    ('978-2-00-000006', 'Bases de données relationnelles', 2008, 'Eyrolles', 450, 3, 2, 1, 5),
                                                                                                                                    ('978-2-00-000007', 'Algorithmique et structures de données', 2012, 'Dunod', 520, 3, 3, 1, 6),
                                                                                                                                    ('978-2-00-000008', 'Introduction à JDBC', 2018, 'Eyrolles', 300, 3, 2, 1, 6),
                                                                                                                                    ('978-2-00-000009', 'Les Misérables', 1862, 'Gallimard', 1500, 3, 3, 2, 1),
                                                                                                                                    ('978-2-00-000010', 'Notre-Dame de Paris', 1831, 'Gallimard', 640, 2, 1, 2, 1),
                                                                                                                                    ('978-2-00-000011', 'Les Contemplations', 1856, 'Gallimard', 480, 3, 2, 2, 1),
                                                                                                                                    ('978-2-00-000012', 'Le monde s''effondre', 1958, 'Présence Africaine', 220, 3, 3, 2, 2),
                                                                                                                                    ('978-2-00-000013', 'Une si longue lettre', 1979, 'NEA', 131, 3, 3, 2, 3),
                                                                                                                                    ('978-2-00-000014', 'Un chant écarlate', 1981, 'NEA', 220, 3, 3, 2, 3),
                                                                                                                                    ('978-2-00-000015', 'L''Aventure ambiguë', 1961, 'Julliard', 190, 2, 1, 2, 4),
                                                                                                                                    ('978-2-00-000016', 'La Flèche de Dieu', 1964, 'Présence Africaine', 300, 3, 3, 2, 2),
                                                                                                                                    ('978-2-00-000017', 'Une brève histoire du temps', 1988, 'Flammarion', 240, 3, 3, 3, 7),
                                                                                                                                    ('978-2-00-000018', 'L''Univers dans une coquille de noix', 2001, 'Odile Jacob', 216, 3, 3, 3, 7),
                                                                                                                                    ('978-2-00-000019', 'Les trous noirs', 2016, 'Flammarion', 160, 3, 2, 3, 7),
                                                                                                                                    ('978-2-00-000020', 'Y a-t-il un grand architecte', 2010, 'Odile Jacob', 200, 1, 0, 3, 7),
                                                                                                                                    ('978-2-00-000021', 'Physique pour tous', 2005, 'Dunod', 350, 3, 3, 3, 7),
                                                                                                                                    ('978-2-00-000022', 'Histoire de l''Afrique noire', 1978, 'Hatier', 702, 3, 3, 4, 8),
                                                                                                                                    ('978-2-00-000023', 'À quand l''Afrique', 2003, 'Éditions de l''Aube', 200, 3, 3, 4, 8),
                                                                                                                                    ('978-2-00-000024', 'Histoire générale de l''Afrique', 1999, 'UNESCO', 900, 3, 3, 4, 8),
                                                                                                                                    ('978-2-00-000025', 'Éthiopiques', 1956, 'Seuil', 120, 2, 1, 4, 10),
                                                                                                                                    ('978-2-00-000026', 'Chants d''ombre', 1945, 'Seuil', 90, 3, 3, 4, 10),
                                                                                                                                    ('978-2-00-000027', 'Le Capital au XXIe siècle', 2013, 'Seuil', 970, 3, 3, 5, 9),
                                                                                                                                    ('978-2-00-000028', 'Capital et idéologie', 2019, 'Seuil', 1200, 3, 3, 5, 9),
                                                                                                                                    ('978-2-00-000029', 'Une brève histoire de l''égalité', 2021, 'Seuil', 288, 3, 3, 5, 9),
                                                                                                                                    ('978-2-00-000030', 'L''économie des inégalités', 2014, 'La Découverte', 128, 3, 3, 5, 9);

-- 20 emprunts
-- colonnes : student_id, book_id, loan_date, due_date, return_date, penalty
INSERT INTO loan (student_id, book_id, loan_date, due_date, return_date, penalty) VALUES
-- 10 emprunts déjà rendus (le dernier a été rendu en retard : 3 jours x 100 FCFA)
(1,  1,  CURRENT_DATE - 60, CURRENT_DATE - 46, CURRENT_DATE - 50, 0),
(2,  9,  CURRENT_DATE - 55, CURRENT_DATE - 41, CURRENT_DATE - 45, 0),
(3,  12, CURRENT_DATE - 50, CURRENT_DATE - 36, CURRENT_DATE - 40, 0),
(4,  17, CURRENT_DATE - 45, CURRENT_DATE - 31, CURRENT_DATE - 35, 0),
(5,  22, CURRENT_DATE - 40, CURRENT_DATE - 26, CURRENT_DATE - 30, 0),
(1,  4,  CURRENT_DATE - 35, CURRENT_DATE - 21, CURRENT_DATE - 25, 0),
(6,  27, CURRENT_DATE - 30, CURRENT_DATE - 16, CURRENT_DATE - 20, 0),
(7,  13, CURRENT_DATE - 28, CURRENT_DATE - 14, CURRENT_DATE - 18, 0),
(2,  2,  CURRENT_DATE - 25, CURRENT_DATE - 11, CURRENT_DATE - 15, 0),
(8,  9,  CURRENT_DATE - 20, CURRENT_DATE - 6,  CURRENT_DATE - 3,  300),
-- 4 emprunts en cours, dans les temps (l'étudiant 13 en a déjà 3 : limite atteinte)
(13, 3,  CURRENT_DATE - 5,  CURRENT_DATE + 9,  NULL, 0),
(13, 15, CURRENT_DATE - 3,  CURRENT_DATE + 11, NULL, 0),
(13, 19, CURRENT_DATE - 2,  CURRENT_DATE + 12, NULL, 0),
(12, 25, CURRENT_DATE - 1,  CURRENT_DATE + 13, NULL, 0),
-- 6 emprunts en retard (en cours et due_date dépassée)
(14, 5,  CURRENT_DATE - 30, CURRENT_DATE - 16, NULL, 0),
(15, 10, CURRENT_DATE - 25, CURRENT_DATE - 11, NULL, 0),
(9,  11, CURRENT_DATE - 20, CURRENT_DATE - 6,  NULL, 0),
(10, 20, CURRENT_DATE - 18, CURRENT_DATE - 4,  NULL, 0),
(14, 6,  CURRENT_DATE - 16, CURRENT_DATE - 2,  NULL, 0),
(11, 8,  CURRENT_DATE - 15, CURRENT_DATE - 1,  NULL, 0);