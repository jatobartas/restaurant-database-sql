CREATE TABLE danie (
    id_dania     NUMBER NOT NULL,
    nazwa_dania  VARCHAR2(20),
    opis         VARCHAR2(20),
    cena         VARCHAR2(20),
    dostępność   VARCHAR2(20),
    produkty     VARCHAR2(20),
    menu_id_menu NUMBER
);

ALTER TABLE danie ADD CONSTRAINT danie_pk PRIMARY KEY ( id_dania );

CREATE TABLE dostawcy (
    id_dostawcy                   NUMBER NOT NULL,
    imię                          VARCHAR2(20),
    nazwisko                      VARCHAR2(20),
    telefon                       NUMBER(9),
    numer_rejestracyjny_samochodu NUMBER,
    kierownik_id_kierownika       NUMBER NOT NULL
);

ALTER TABLE dostawcy ADD CONSTRAINT dostawcy_pk PRIMARY KEY ( id_dostawcy );

CREATE TABLE kierownik (
    id_kierownika NUMBER NOT NULL,
    imię          VARCHAR2(20),
    nazwisko      VARCHAR2(20),
    telefon       NUMBER(9),
    pesel         NUMBER(11)
);

ALTER TABLE kierownik ADD CONSTRAINT kierownik_pk PRIMARY KEY ( id_kierownika );

CREATE TABLE klienci (
    id_klienta NUMBER NOT NULL,
    imię       VARCHAR2(20),
    nazwisko   VARCHAR2(20),
    telefon    NUMBER(9)
);

ALTER TABLE klienci ADD CONSTRAINT klienci_pk PRIMARY KEY ( id_klienta );

CREATE TABLE menu (
    id_menu           NUMBER NOT NULL,
    lista_dań         VARCHAR2(20),
    data_aktualizacji VARCHAR2(20)
);

ALTER TABLE menu ADD CONSTRAINT menu_pk PRIMARY KEY ( id_menu );

CREATE TABLE płatności (
    id_płatności         NUMBER NOT NULL,
    id_rachunku_1        NUMBER,
    data_płatności       DATE,
    godzina              DATE,
    kwota                NUMBER,
    metoda_płatności     VARCHAR2(20),
    rachunki_id_rachunku NUMBER NOT NULL
);

CREATE UNIQUE INDEX płatności__idx ON
    płatności (
        rachunki_id_rachunku
    ASC );

ALTER TABLE płatności ADD CONSTRAINT płatności_pk PRIMARY KEY ( id_płatności );

CREATE TABLE pracownicy (
    id_pracownika           NUMBER NOT NULL,
    imię                    VARCHAR2(20),
    nazwisko                VARCHAR2(20),
    rola                    VARCHAR2(20),
    telefon                 NUMBER(9),
    pesel                   NUMBER(11),
    kierownik_id_kierownika NUMBER
);

ALTER TABLE pracownicy ADD CONSTRAINT pracownicy_pk PRIMARY KEY ( id_pracownika );

CREATE TABLE rachunki (
    id_rachunku              NUMBER NOT NULL,
    id_klienta               NUMBER,
    data_zamówienia          DATE,
    godzina                  DATE,
    status                   VARCHAR2(20),
    pracownicy_id_pracownika NUMBER NOT NULL
);

ALTER TABLE rachunki ADD CONSTRAINT rachunki_pk PRIMARY KEY ( id_rachunku );

CREATE TABLE relation_1 (
    klienci_id_klienta       NUMBER NOT NULL,
    rezerwacje_id_rezerwacji NUMBER NOT NULL
);

ALTER TABLE relation_1 ADD CONSTRAINT relation_1_pk PRIMARY KEY ( klienci_id_klienta,
                                                                  rezerwacje_id_rezerwacji );

CREATE TABLE rezerwacje (
    id_rezerwacji      NUMBER NOT NULL,
    id_klienta         NUMBER,
    data_rezerwacji    DATE,
    godzina            DATE,
    ilość_osób         INTEGER,
    status             VARCHAR2(20),
    stoliki_id_stolika NUMBER
);

ALTER TABLE rezerwacje ADD CONSTRAINT rezerwacje_pk PRIMARY KEY ( id_rezerwacji );

CREATE TABLE składniki (
    id_składnika         VARCHAR2(20) NOT NULL,
    nazwa                VARCHAR2(20),
    gramatura            FLOAT,
    dostawcy_id_dostawcy NUMBER NOT NULL,
    danie_id_dania       NUMBER
);

ALTER TABLE składniki ADD CONSTRAINT składniki_pk PRIMARY KEY ( id_składnika );

CREATE TABLE stoliki (
    id_stolika           NUMBER NOT NULL,
    numer_stolika        VARCHAR2(20),
    liczba_miejsc        VARCHAR2(20),
    status               VARCHAR2(20),
    rachunki_id_rachunku NUMBER NOT NULL
);

CREATE UNIQUE INDEX stoliki__idx ON
    stoliki (
        rachunki_id_rachunku
    ASC );

ALTER TABLE stoliki ADD CONSTRAINT stoliki_pk PRIMARY KEY ( id_stolika );

ALTER TABLE danie
    ADD CONSTRAINT danie_menu_fk FOREIGN KEY ( menu_id_menu )
        REFERENCES menu ( id_menu );

ALTER TABLE dostawcy
    ADD CONSTRAINT dostawcy_kierownik_fk FOREIGN KEY ( kierownik_id_kierownika )
        REFERENCES kierownik ( id_kierownika );

ALTER TABLE płatności
    ADD CONSTRAINT płatności_rachunki_fk FOREIGN KEY ( rachunki_id_rachunku )
        REFERENCES rachunki ( id_rachunku );

ALTER TABLE pracownicy
    ADD CONSTRAINT pracownicy_kierownik_fk FOREIGN KEY ( kierownik_id_kierownika )
        REFERENCES kierownik ( id_kierownika );

ALTER TABLE rachunki
    ADD CONSTRAINT rachunki_pracownicy_fk FOREIGN KEY ( pracownicy_id_pracownika )
        REFERENCES pracownicy ( id_pracownika );

ALTER TABLE relation_1
    ADD CONSTRAINT relation_1_klienci_fk FOREIGN KEY ( klienci_id_klienta )
        REFERENCES klienci ( id_klienta );

ALTER TABLE relation_1
    ADD CONSTRAINT relation_1_rezerwacje_fk FOREIGN KEY ( rezerwacje_id_rezerwacji )
        REFERENCES rezerwacje ( id_rezerwacji );

ALTER TABLE rezerwacje
    ADD CONSTRAINT rezerwacje_stoliki_fk FOREIGN KEY ( stoliki_id_stolika )
        REFERENCES stoliki ( id_stolika );

ALTER TABLE składniki
    ADD CONSTRAINT składniki_danie_fk FOREIGN KEY ( danie_id_dania )
        REFERENCES danie ( id_dania );

ALTER TABLE składniki
    ADD CONSTRAINT składniki_dostawcy_fk FOREIGN KEY ( dostawcy_id_dostawcy )
        REFERENCES dostawcy ( id_dostawcy );

ALTER TABLE stoliki
    ADD CONSTRAINT stoliki_rachunki_fk FOREIGN KEY ( rachunki_id_rachunku )
        REFERENCES rachunki ( id_rachunku );
