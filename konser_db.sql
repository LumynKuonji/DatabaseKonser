create table konser (
    id_konser int primary key auto_increment,
    nama_konser varchar(50) not null,
    artis varchar(50) not null,
    lokasi varchar(200) not null,
    tanggal date not null,
    waktu_mulai time not null
);

create table kategori_tiket (
    id_kategori int primary key auto_increment,
    nama_kategori varchar(50) not null
);

create table tiket (
    id_tiket int primary key auto_increment,
    id_konser int,
    id_kategori int,
    harga_tiket decimal(15,2) not null,
    kapasitas_tiket int not null,
    status_tiket varchar(20) generated always as (CASE 
        WHEN kapasitas_tiket < 20 THEN 'Tidak memadai' 
        ELSE 'Memadai'  
    END),
    foreign key (id_konser) references konser(id_konser),
    foreign key (id_kategori) references kategori_tiket(id_kategori)
);

create table user_akun (
    id_user int primary key auto_increment,
    nama_user varchar(200) not null,
    email_user varchar(255) not null,
    no_telp varchar(20) not null
);

create table detail_transaksi (
    id_detail int primary key auto_increment,
    id_transaksi int,
    id_tiket int,
    jumlah_tiket int not null,
    subtotal decimal(20,2) not null,
    foreign key (id_transaksi) references transaksi(id_transaksi),
    foreign key (id_tiket) references tiket(id_tiket)
);

create table transaksi (
    id_transaksi int primary key auto_increment,
    id_user int,
    metode_pembayaran varchar(50) not null,
    tanggal_pesan date default curdate(),
    total_bayar decimal(20,2) not null,
    foreign key (id_user) references user_akun(id_user)
);

insert into konser (nama_konser, artis, lokasi, tanggal, waktu_mulai) values
('Konser Rock', 'The Rockers', 'Stadion Utama', '2024-09-15', '19:00:00'),
('Konser Pop', 'Pop Stars', 'Arena Musik', '2024-10-20', '20:30:00'),
('Konser Jazz', 'Jazz Masters', 'Teater Jazz', '2024-11-05', '18:30:00');

insert into konser (nama_konser, artis, lokasi, tanggal, waktu_mulai) values
('Konser Pesta Natal', 'Tenxi, Tiara Andini, Rossa', 'Stadion BungKarno', '2025-12-25', '20:00:00');

insert into konser (nama_konser, artis, lokasi, tanggal, waktu_mulai) values
('Konser JKT48', 'JKT48', 'Teater Jakarta', '2026-01-20', '19:00:00'),
('Konser Aespa', 'Aespa', 'Gelora BungKarno', '2026-04-10', '18:00:00'),
('Konser BlackPink', 'BlackPink', 'Gelora BungKarno', '2026-07-29', '19:30:00'),
('Konser Dewa19', 'Dewa 19', 'ICE BSD', '2026-05-30', '15:00:00'),
('Konser HeartToHearts', 'HeartToHearts', 'Jakarta International Stadium (JIS)', '2026-04-30', '19:00:00'),
('Konser Coldplay', 'Coldplay', 'Gelora BungKarno', '2026-07-28','20:00:00'),
('Konser Maroon 5', 'Maroon 5', 'Jakarta International Stadium (JIS)','2026-05-18', '19:30:00');

insert into kategori_tiket (nama_kategori) values
('Reguler'),
('VIP'),
('VVIP'),
('Backstage');

drop table konser;
drop table tiket;
drop table transaksi;
drop table detail_transaksi;
drop table kategori_tiket;
drop table user_akun;

truncate user_akun;
truncate transaksi;
truncate detail_transaksi;
truncate tiket;

select * from konser;
select * from kategori_tiket;
select * from tiket;
select * from transaksi;
select * from detail_transaksi;
select * from user_akun;


insert into tiket (id_konser, id_kategori, harga_tiket, kapasitas_tiket) values
(1, 1, 500000.00, 100),
(1, 2, 1000000.00, 120),
(1, 3, 2000000.00, 130),
(2, 1, 400000.00, 90),
(2, 2, 800000.00, 80),
(3, 1, 600000.00, 250),
(3, 2, 1200000.00, 28),
(3, 3, 1600000.00, 20);

insert into tiket (id_konser, id_kategori, harga_tiket, kapasitas_tiket) values
(4,1,200000.00,200),
(5,1,300000.00,300),
(5,2,540000.00,90),
(5,3,700000.00,30),
(6,1,1500000.00,1000),
(6,2,3000000.00,50),
(6,3,7000000.00,40),
(7,1,2500000.00,300),
(7,2,3400000.00,90),
(7,3,5000000.00,30),
(7,4,11000000.00,20),
(8,1,200000.00,90),
(9,1,1000000.00,1340),
(9,2,1400000.00,300),
(10,1,500000.00,1000),
(10,2,750000.00,210),
(10,3,1000000.00,30),
(11,1,555000.00,1030),
(11,2,950000.00,270),
(11,3,1200000.00,30);

SELECT p.nama_konser, p.artis, p.lokasi, p.tanggal, p.waktu_mulai, k.nama_kategori, t.harga_tiket, t.kapasitas_tiket, t.status_tiket
            FROM tiket t
            JOIN konser p ON t.id_konser = p.id_konser
            JOIN kategori_tiket k ON t.id_kategori = k.id_kategori;

SELECT t.id_tiket, k.nama_kategori,
                           t.harga_tiket, t.kapasitas_tiket, t.status_tiket
                    FROM tiket t
                    RIGHT JOIN konser p ON t.id_konser = p.id_konser
                    LEFT JOIN kategori_tiket k ON t.id_kategori = k.id_kategori;

delete from transaksi where id_transaksi = 11;

CREATE VIEW LaporanTicketKonser AS SELECT k.nama_konser as NAMA_KONSER, SUM(d.jumlah_tiket) AS JUMLAH_TICKET, 
SUM(d.subtotal) AS TOTAL_PENDAPATAN FROM detail_transaksi d INNER JOIN tiket t ON t.id_tiket = d.id_tiket
INNER JOIN konser k ON k.id_konser = t.id_konser GROUP BY NAMA_KONSER;

CREATE VIEW LaporanUserBertransaksi AS SELECT u.nama_user as NAMA_USER, count(t.id_transaksi) as JUMLAH_TRANSAKSI FROM transaksi t
INNER JOIN user_akun u ON t.id_user = u.id_user GROUP BY NAMA_USER HAVING JUMLAH_TRANSAKSI > 1;

CREATE VIEW LaporanPenggunaanPembayaran AS SELECT metode_pembayaran as NAMA_PEMBAYARAN, count(id_transaksi) as JUMLAH_PEMBAYARAN FROM transaksi t GROUP BY NAMA_PEMBAYARAN;

CREATE VIEW LaporanTotalperTanggal AS SELECT tanggal_pesan as TANGGAL, SUM(total_bayar) as TOTAL_BAYAR FROM transaksi t GROUP BY TANGGAL;

CREATE OR REPLACE VIEW LaporanKategoriperTrasaksi AS SELECT k.nama_kategori as NAMA_KATEGORI, count(d.subtotal) as TOTAL_TRANSAKSI FROM detail_transaksi d INNER JOIN tiket t ON d.id_tiket = t.id_tiket 
INNER JOIN kategori_tiket k ON t.id_kategori = k.id_kategori GROUP BY NAMA_KATEGORI;


SHOW FULL TABLES IN konser_db WHERE TABLE_TYPE LIKE 'VIEW';

