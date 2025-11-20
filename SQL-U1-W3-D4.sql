--use master;
--CREATE DATABASE Archivio;
USE Archivio;

CREATE TABLE Impiegato (
IDImpiegato INT IDENTITY(1,1) PRIMARY KEY,
Cognome VARCHAR(50) NOT NULL,
Nome VARCHAR(50) NOT NULL,
CodiceFiscale VARCHAR(16) NOT NULL,
Eta INT NOT NULL,
RedditoMensile DECIMAL NOT NULL,
DetrazioneFiscale BIT NOT NULL
);


CREATE TABLE Impiego (
IDImpiego INT IDENTITY(1,1) PRIMARY KEY,
TipoImpiego VARCHAR(50) NOT NULL,
Assunzione DATETIME NOT NULL,
IDImpiegato INT NOT NULL,
CONSTRAINT FK_Impiegato_Impiego
FOREIGN KEY (IDImpiegato)
REFERENCES Impiegato(IDImpiegato)
);

INSERT INTO Impiegato (Cognome, Nome, CodiceFiscale, Eta, RedditoMensile, DetrazioneFiscale) VALUES
('Rossi','Marco','RSSMRC80A01F205X',34,1200,1),
('Bianchi','Luca','BNCLCU85B15H501Z',28,900,0),
('Verdi','Anna','VRDANN90C10F205D',32,1500,1),
('Gallo','Giulia','GLLGLL95D20F205T',30,780,0),
('Gatti','Giorgio','GTTGRG88E10F205A',45,2000,1),
('Greco','Maria','GRCMRA92F05H501G',26,820,1),
('Ferrari','Paolo','FRRPLL81G01F205L',40,1700,0),
('Conti','Chiara','CNTCHR87H09F205M',33,1100,1),
('Costa','Davide','CSTDVD90L12F205Q',29,750,0),
('Romano','Sara','RMNSRA93M30F205B',31,950,1),
('Gentile','Elisa','GNTLSA94A15F205S',27,840,1),
('Giordano','Lorenzo','GRDLNZ85B20F205J',43,2200,0),
('Moretti','Alessia','MRTLSS89C25H501X',35,1300,1),
('Marini','Stefano','MRNSTF82D30F205G',41,1600,1),
('Riva','Simone','RVASM90E04F205K',30,800,0),
('Guerra','Elena','GRRLNE91F30F205P',38,1450,1),
('Gallo','Daniele','GLLDNL88G15F205C',36,1750,0),
('Greco','Luigi','GRCLGU87H10H501A',39,1250,1),
('Ferri','Ilaria','FRRILR92A01F205M',27,700,0),
('Colombo','Marta','CLMMRT95B20F205S',25,650,1);


INSERT INTO Impiego (TipoImpiego, Assunzione, IDImpiegato) VALUES
('Amministrazione', CONVERT(DATETIME, '2007-01-10', 120), 1),
('Produzione',      CONVERT(DATETIME, '2006-12-15', 120), 1),
('Marketing',       CONVERT(DATETIME, '2008-03-20', 120), 1),
('Vendite',         CONVERT(DATETIME, '2007-05-12', 120), 1),
('Direzione',       CONVERT(DATETIME, '2005-09-01', 120), 1),
('Logistica',       CONVERT(DATETIME, '2007-02-18', 120), 1),
('Produzione',      CONVERT(DATETIME, '2006-07-22', 120), 1),
('Amministrazione', CONVERT(DATETIME, '2008-01-10', 120), 1),
('Magazzino',       CONVERT(DATETIME, '2007-11-30', 120), 1),
('Vendite',         CONVERT(DATETIME, '2007-04-05', 120), 1),
('Marketing',       CONVERT(DATETIME, '2007-12-01', 120), 1),
('Direzione',       CONVERT(DATETIME, '2006-06-10', 120), 1),
('Produzione',      CONVERT(DATETIME, '2008-02-28', 120), 1),
('Amministrazione', CONVERT(DATETIME, '2007-03-12', 120), 1),
('Logistica',       CONVERT(DATETIME, '2007-09-19', 120), 1),
('Marketing',       CONVERT(DATETIME, '2007-01-25', 120), 1),
('Vendite',         CONVERT(DATETIME, '2008-09-30', 120), 1),
('Magazzino',       CONVERT(DATETIME, '2007-07-17', 120), 1),
('Produzione',      CONVERT(DATETIME, '2008-12-10', 120), 1),
('Amministrazione', CONVERT(DATETIME, '2006-03-03', 120), 1);
INSERT INTO Impiego (IDImpiegato, TipoImpiego, Assunzione)
SELECT IDImpiegato, 'Full-time', CONVERT(DATETIME, '2007-01-10', 120)
FROM Impiegato
WHERE IDImpiegato = 1;
SELECT COUNT (*) FROM Impiegato;

--a. Visualizzare tutti gli impiegati oltre i 29 anni;  
SELECT * FROM Impiegato WHERE Eta > 29;
--b. Visualizzare tutti gli impiegati con un reddito di almeno 800 euro mensili;  
SELECT * FROM Impiegato WHERE RedditoMensile>=800;
--c. Visualizzare tutti gli impiegati che posseggono la detrazione fiscale;  
SELECT *FROM Impiegato WHERE DetrazioneFiscale=1;
--d. Visualizzare tutti gli impiegati che non posseggono la detrazione fiscale;
SELECT *FROM Impiegato WHERE DetrazioneFiscale=0;
--e. Visualizzare tutti gli impiegati cui il cognome cominci con una lettera G e li visualizzi in ordine alfabetico;  
SELECT * FROM Impiegato WHERE Cognome LIKE 'G%' ORDER BY Cognome,Nome;
--f. Visualizzare il numero totale degli impiegati registrati nella base dati;  
SELECT COUNT (*) AS TotaleImpiegati FROM Impiegato;
--g. Visualizzare il totale dei redditi mensili di tutti gli impiegati;
SELECT SUM (RedditoMensile)AS TotaleRedditi FROM Impiegato;
--h. Visualizzare la media dei redditi mensili di tutti gli impiegati;  
SELECT AVG(RedditoMensile) AS MediaRedditi FROM Impiegato;
--i. Visualizzare l’importo del reddito mensile maggiore;
SELECT MAX(RedditoMensile) AS RedditoMassimo FROM Impiegato;
--j. Visualizzare l’importo del reddito mensile minore;  
SELECT MIN(RedditoMensile) AS RedditoMinimo FROM Impiegato;
--k. Visualizzare gli impiegati assunti dall’ 01/01/2007 all’ 01/01/2008;  
	