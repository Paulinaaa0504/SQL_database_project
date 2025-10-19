CREATE TABLE panstwa(
    panstwo_id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(45)
);

CREATE TABLE miasta(
    miasto_id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(45),
    panstwo_id INT,
    FOREIGN KEY (panstwo_id) REFERENCES panstwa(panstwo_id)
);

CREATE TABLE adresy(
    adres_id INT PRIMARY KEY AUTO_INCREMENT,
    adres VARCHAR(60),
    miasto_id INT,
    FOREIGN KEY (miasto_id) REFERENCES miasta(miasto_id)
);

CREATE TABLE klienci (
    klient_id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(45) NOT NULL,
    nazwisko VARCHAR(45) NOT NULL,
    telefon VARCHAR(50),
    email VARCHAR(100),
    adres_id INT,
    data_urodzenia DATE,
    numer_paszportu VARCHAR(20),
    FOREIGN KEY (adres_id) REFERENCES adresy(adres_id)
);

CREATE TABLE bliscy (
    bliski_id INT PRIMARY KEY AUTO_INCREMENT,
    klient_id INT,
    imie VARCHAR(45),
    nazwisko VARCHAR(45),
    telefon VARCHAR(50),
    email VARCHAR(100),
    FOREIGN KEY (klient_id) REFERENCES klienci(klient_id)
);

CREATE TABLE stanowiska (
    stanowisko_id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(50) NOT NULL
);

CREATE TABLE pracownicy (
    pracownik_id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(45) NOT NULL,
    nazwisko VARCHAR(45) NOT NULL,
    stanowisko_id INT,
    telefon VARCHAR(50),
    email VARCHAR(100),
    FOREIGN KEY (stanowisko_id) REFERENCES stanowiska(stanowisko_id)
);

CREATE TABLE wyplaty(
    wyplata_id INT PRIMARY KEY AUTO_INCREMENT,
    pracownik_id INT,
    kwota DECIMAL(10, 2),
    data_wyplaty DATE,
    FOREIGN KEY (pracownik_id) REFERENCES pracownicy(pracownik_id)
);

CREATE TABLE rodzaje_wycieczek (
    rodzaj_id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(100) NOT NULL
);

CREATE TABLE wycieczki (
    wycieczka_id INT PRIMARY KEY AUTO_INCREMENT,  
    nazwa VARCHAR(255) NOT NULL,
    kierunek VARCHAR(255) NOT NULL,
    opis TEXT,
    rodzaj_id INT,
    czas_trwania INT,
    liczba_uczestnikow INT,
    krajowa TINYINT(1) NOT NULL,
    FOREIGN KEY (rodzaj_id) REFERENCES rodzaje_wycieczek(rodzaj_id)  
);

CREATE TABLE zrealizowane_wyjazdy (
    wyjazd_id INT PRIMARY KEY AUTO_INCREMENT,
    wycieczka_id INT,
    data_rozpoczecia DATE,
    data_zakonczenia DATE,
    liczba_uczestnikow INT,
    FOREIGN KEY (wycieczka_id) REFERENCES wycieczki(wycieczka_id)
);

CREATE TABLE koszty_wycieczek_2022(
    koszt_id INT PRIMARY KEY AUTO_INCREMENT,
    wycieczka_id INT,
    cena_przejazd DECIMAL(10, 2),
    cena_nocleg DECIMAL(10, 2),
    cena_ubezpieczenie DECIMAL(10, 2),
    cena_organizacja DECIMAL (10, 2),
    FOREIGN KEY (wycieczka_id) REFERENCES wycieczki(wycieczka_id)
);

CREATE TABLE koszty_wycieczek_2023(
    koszt_id INT PRIMARY KEY AUTO_INCREMENT,
    wycieczka_id INT,
    cena_przejazd DECIMAL(10, 2),
    cena_nocleg DECIMAL(10, 2),
    cena_ubezpieczenie DECIMAL(10, 2),
    cena_organizacja DECIMAL (10, 2),
    FOREIGN KEY (wycieczka_id) REFERENCES wycieczki(wycieczka_id)
);

CREATE TABLE koszty_wycieczek_2024(
    koszt_id INT PRIMARY KEY AUTO_INCREMENT,
    wycieczka_id INT,
    cena_przejazd DECIMAL(10, 2),
    cena_nocleg DECIMAL(10, 2),
    cena_ubezpieczenie DECIMAL(10, 2),
    cena_organizacja DECIMAL (10, 2),
    FOREIGN KEY (wycieczka_id) REFERENCES wycieczki(wycieczka_id)
);

CREATE TABLE platnosci (
    platnosc_id INT PRIMARY KEY AUTO_INCREMENT,
    uczestnik_id INT,
    kwota DECIMAL(10, 2),
    data DATETIME,
    FOREIGN KEY (uczestnik_id) REFERENCES uczestnicy_wyjazdow(uczestnik_id)
);

CREATE TABLE uczestnicy_wyjazdow (
    uczestnik_id INT PRIMARY KEY AUTO_INCREMENT,
    wyjazd_id INT,
    klient_id INT,
    FOREIGN KEY (klient_id) REFERENCES klienci(klient_id),
    FOREIGN KEY (wyjazd_id) REFERENCES zrealizowane_wyjazdy(wyjazd_id)
);

