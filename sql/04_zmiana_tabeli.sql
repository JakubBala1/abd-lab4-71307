-- Jesli tabela jest zablokowana dluzej niz 2 sekundy, nastepuje przerwanie pracy
SET lock_timeout = '2s';
-- Zmiana typu istniejacej kolumny wymusza przebudowe calej tabeli i blokuje wszystkie sesje
ALTER TABLE konta ALTER COLUMN saldo TYPE NUMERIC(14, 2);
