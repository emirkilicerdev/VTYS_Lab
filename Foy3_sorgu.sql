CREATE DATABASE Foy3;
Use Foy3;

--Birimler tablosu
CREATE TABLE birimler (
    birim_id INT PRIMARY KEY IDENTITY(1,1),
    birim_ad CHAR(25) NOT NULL
);

--Calisanlar tablosu
CREATE TABLE calisanlar (
    calisan_id INT PRIMARY KEY IDENTITY(1,1),
    ad CHAR(25) NOT NULL,
    soyad CHAR(25) NOT NULL,
    maas INT,
    katilmaTarihi DATETIME,
    calisan_birim_id INT,
    FOREIGN KEY (calisan_birim_id) REFERENCES birimler(birim_id)
);

--Unvan tablosu
CREATE TABLE unvan (
    unvan_calisan_id INT NOT NULL,
    unvan_calisan CHAR(25),
    unvan_tarih DATETIME,
    FOREIGN KEY (unvan_calisan_id) REFERENCES calisanlar(calisan_id)
);

--Ikramiye tablosu
CREATE TABLE ikramiye (
    ikramiye_calisan_id INT NOT NULL,
    ikramiye_ucret INT,
    ikramiye_tarih DATETIME,
    FOREIGN KEY (ikramiye_calisan_id) REFERENCES calisanlar(calisan_id)
);

INSERT INTO birimler (birim_ad)
VALUES
('Yazýlým'),
('Donaným'),
('Güvenlik');

INSERT INTO calisanlar (ad, soyad, maas, katilmaTarihi, calisan_birim_id)
VALUES 
('Ýsmail', 'Ýþeri', 100000, '2014-02-20', 1),
('Hami', 'Satýlmýþ', 80000, '2014-06-11', 1),
('Dumuþ', 'Þahin', 300000, '2014-02-20', 2),
('Kaðan', 'Yazar', 500000, '2014-02-20', 3),
('Meryem', 'Soysaldý', 500000, '2014-06-11', 3),
('Duygu', 'Akþehir', 200000, '2014-06-11', 2),
('Kübra', 'Seyhan', 75000, '2014-01-20', 1),
('Gülcan', 'Yýldýz', 90000, '2014-04-11', 3);

INSERT INTO ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih)
VALUES
(1, 5000, '2016-02-20'),
(2, 3000, '2016-06-11'),
(3, 4000, '2016-02-20'),
(1, 4500, '2016-02-20'),
(2, 3500, '2016-06-11');

INSERT INTO unvan (unvan_calisan_id, unvan_calisan, unvan_tarih)
VALUES
(1, 'Yönetici', '2016-02-20'),
(2, 'Personel', '2016-06-11'),
(8, 'Personel', '2016-06-11'),
(5, 'Müdür', '2016-06-11'),
(4, 'Yönetici Yardýmcýsý', '2016-06-11'),
(7, 'Personel', '2016-06-11'),
(6, 'Takým Lideri', '2016-06-11'),
(3, 'Takým Lideri', '2016-06-11');

SELECT * FROM birimler;
SELECT * FROM calisanlar;
SELECT * FROM unvan;
SELECT * FROM ikramiye;

--3.Yazýlým veya donaným birimlerinde çalýþanlarýn ad, soyad ve maaþ bilgileri
SELECT ad, soyad, maas
FROM calisanlar
JOIN birimler ON calisanlar.calisan_birim_id = birimler.birim_id
WHERE birim_ad = 'Yazýlým' OR birim_ad = 'Donaným' ;

--4.Maaþý en yüksek olan çalýþanlarýn ad, soyad ve maaþ bilgileri
SELECT ad, soyad, maas
FROM calisanlar
WHERE maas = (SELECT MAX(maas) FROM calisanlar);

--5.Birimlerin her birinde kaç adet çalýþan olduðunu ve birimlerin isimlerini listele
SELECT birim_ad, COUNT(*)
FROM calisanlar
JOIN birimler ON calisanlar.calisan_birim_id = birimler.birim_id
GROUP BY birimler.birim_ad;

--6.Birden fazla çalýþana ait olan unvanlarýn isimlerini ve o unvan altýnda çalýþanlarýn sayýsýný listele
SELECT unvan_calisan, COUNT(unvan_calisan_id) AS CalisanSayisi 
FROM unvan
GROUP BY unvan_calisan
HAVING COUNT(unvan_calisan_id) > 1;


--7.Maaþlarý “50000” ve “100000” arasýnda deðiþen çalýþanlarýn ad, soyad ve maaþ bilgileri
SELECT ad, soyad, maas
FROM calisanlar
WHERE maas BETWEEN 50000 AND 100000;

--8.Ýkramiye hakkýna sahip çalýþanlara ait ad, soyad, birim, unvan ve ikramiye ücreti bilgileri
SELECT ad, soyad, birim_ad, unvan_calisan, SUM(ikramiye_ucret)
FROM calisanlar
JOIN ikramiye ON calisan_id = ikramiye_calisan_id
JOIN unvan ON calisan_id = unvan_calisan_id
JOIN birimler ON calisan_birim_id = birim_id
GROUP BY ad, soyad, birim_ad, unvan_calisan

--9.Ünvaný “Yönetici” ve “Müdür” olan çalýþanlarýn ad, soyad ve ünvanlarýný listele
SELECT ad, soyad, unvan_calisan
FROM calisanlar
JOIN unvan ON unvan_calisan_id = calisan_id
WHERE unvan_calisan = 'Yönetici' AND unvan_calisan = 'Müdür'

--10.Her bir birimde en yüksek maaþ alan çalýþanlarýn ad, soyad ve maaþ bilgileri
SELECT ad, soyad, maas,birim_ad
FROM calisanlar
JOIN birimler ON calisanlar.calisan_birim_id = birimler.birim_id
WHERE calisanlar.maas IN ( SELECT MAX(maas) FROM calisanlar GROUP BY calisan_birim_id);