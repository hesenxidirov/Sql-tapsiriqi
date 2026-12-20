# Tələbələrin kurslara qeydiyyatı – Fərdi SQL layihəsi

- **Ad, Soyad:** _<ADINIZI BURA YAZIN>_
- **Tələbə ID:** _<ID-NİZİ BURA YAZIN>_
- **Kurs:** Verilənlər bazası, Payız 2026
- **İstifadə olunan DBMS:** MySQL 8.0.16+ (CHECK məhdudiyyətləri üçün bu versiya lazımdır)

## Layihənin təsviri

Universitetin Qeydiyyat ofisinin bir böyük cədvəldə (spreadsheet) saxladığı tələbə–kurs məlumatı
1NF → 2NF → 3NF addımları ilə normallaşdırılıb və 7 cədvəldən ibarət relyasiyalı verilənlər bazası ilə əvəz edilib:
`departments`, `instructors`, `courses`, `students`, `student_phones`, `semesters`, `enrollments`.

## Fayllar

| Fayl | Təsvir |
|------|--------|
| `normalization.pdf` | Anomaliyalar və 1NF / 2NF / 3NF addımları |
| `er_diagram.png` | Son 3NF dizaynın ER diaqramı |
| `schema.sql` | CREATE TABLE əmrləri (PK, FK, NOT NULL, UNIQUE, CHECK) |
| `data.sql` | Nümunə məlumatlar (4 fakültə, 7 müəllim, 16 tələbə, 10 kurs, 51 qeydiyyat) |
| `queries.sql` | Q1–Q12 sorğuları |

## Necə işlətmək (ardıcıllıq vacibdir)

```bash
mysql -u root -p < schema.sql    # 1. bazanı və cədvəlləri yaradır
mysql -u root -p < data.sql      # 2. nümunə məlumatları daxil edir
mysql -u root -p < queries.sql   # 3. sorğuları işlədir
```

`schema.sql` DROP TABLE IF EXISTS ilə başladığı üçün bir neçə dəfə işlədilə bilər.
Sorğuları yenidən işlətməzdən əvvəl (Q11 və Q12 məlumatı dəyişir) `schema.sql` → `data.sql` ardıcıllığını təkrar işlədin.
