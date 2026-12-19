-- Ustawienie 8 sekund zapasu, aby krotka transakcja zdazyla sie zakonczyc
SET lock_timeout = '8s';
-- Dodanie nowej kolumny nie przepisuje calej tabeli
ALTER TABLE konta ADD COLUMN saldo_nowe NUMERIC(14, 2);
-- Przepisanie danych do nowej kolumny (nie blokuje odczytow SELECT)
UPDATE konta SET saldo_nowe = saldo;
