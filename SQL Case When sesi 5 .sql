Latihan Case When:
SELECT ord.order_id,
       usr.first_name,
       usr.last_name,
       ord.status,
       CASE -->> Ada Kasus
           WHEN status = 'Complete' THEN 'Selesai' --> Dimana situasinya
           WHEN status = 'Shipped' THEN 'Dalam Pengiriman' --> Dimana situasinya
           WHEN status = 'Processing' THEN 'Diproses' --> Dimana situasinya
           WHEN status = 'Cancelled' THEN 'Dibatalkan' --> Dimana situasinya
       ELSE 'Lainnya' --> Dimana tidak memenuhi kriteria situasinya
       END Order_Kategori
FROM `bigquery-public-data.thelook_ecommerce.orders` as ord-- atau mau users
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` as usr -- Jenis Joinnya apa
ON ord.user_id = usr.id                                          -- Kunci nya apa, dan harus sama
LIMIT 5