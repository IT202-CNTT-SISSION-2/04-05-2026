CREATE  DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE TEAM (
	MaTeam VARCHAR(10) PRIMARY KEY,
    TenTeam VARCHAR(100),
    QuocGia VARCHAR(100),
    ChuSoHuu VARCHAR(100),
    NamThanhLap INT
);

CREATE TABLE Player (
	MaPlayer VARCHAR(10) PRIMARY KEY,
    HoTen VARCHAR(100),
    NickName VARCHAR(100),
    ViTri VARCHAR(50),
    Luong DECIMAL(15,2),
    MaTeam VARCHAR(10),
    FOREIGN KEY (MaTeam) REFERENCES Team(MaTeam)
);

CREATE TABLE Matches(
	MaMatch VARCHAR(10) PRIMARY KEY,
    ThoiGianBatDau DATETIME,
    KetQua VARCHAR(50)
);

CREATE TABLE Match_Statistic (
	MaMatch VARCHAR(10),
    MaPlayer VARCHAR(10),
    Kills INT,
    Deaths INT,
    Assists INT,
    PRIMARY KEY (MaMatch, MaPlayer),
    FOREIGN KEY (MaMatch) REFERENCES Matches(MaMatch),
    FOREIGN KEY (MaPlayer) REFERENCES Player(MaPlayer)
);

ALTER TABLE Matches
ADD GiaiThuong DECIMAL(15,2);

ALTER TABLE Team 
CHANGE QuocGia KhuVuc VARCHAR(100);

DROP TABLE Match_Statistic;
DROP TABLE Matches;

INSERT INTO Team VALUES
('T01','GAM Esports','VietNam','GAM Corp',2014),
('T02','Saigon Buffalo','VietNam','SGB Owner',2016),
('T03','T1','korea','SKT',2003),
('T04','Gen.G','Korea','Gen Corp',2017),
('T05','EDG','China','EDG Owner',2013);

INSERT INTO Player VALUES
('P01','Nguyen Van A','Levi','Jungler',100000000,'T01'),
('P02','Tran van B','Froggy','Mid',80000000,'T02'),
('P03','lee sang-hyeok','Faker','Mid',200000000,'T03'),
('P04','kim jea-hyuk','ruker','ADC',150000000,'T04'),
('P05','Zhao li','scout','Mid',120000000,'T05');

INSERT INTO Matches VALUES
('MS_001','2026-05-01','2-1','50000000'),
('MS_002','2026-05-02','2-0','60000000'),
('MS_003','2026-05-03','1-2','55000000'),
('MS_004','2026-05-04','2-1','65000000'),
('MS_007','2026-05-05','3-2','100000000');

INSERT INTO Match_Statistic VALUES
('MS_001','P01','5','2','7'),
('MS_002','P02','3','4','6'),
('MS_003','P03','10','1','5'),
('MS_004','P04','7','3','4'),
('MS_007','P05','9','8','2');

SET SQL_SAFE_UPDATES = 0;
UPDATE Player 
SET Luong = Luong *0.2
WHERE ViTri = 'Jungler';

DELETE FROM Team
WHERE ChuSoHuu IS NULL;

SELECT *
FROM Player
WHERE Luong BETWEEN 50000000 AND 150000000;

SELECT *
FROM Matches 
WHERE MaMatch = 'MS_007';

SELECT NickName, ViTri
FROM Player
WHERE MaTeam IN(
	SELECT MaTeam
    FROM Team
    WHERE KhuVuc = 'VietNam'
);


    