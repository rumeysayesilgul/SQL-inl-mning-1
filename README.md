# FailSafe IT

## ER-diagram

[Öppna ER-diagrammet (PDF)](./ER%20Diagram.pdf)

## Normaliseringsmotivering

**1NF (första normalformen)**  
Varje kolumn innehåller ett värde per rad. I `Kunder` lagras till exempel organisationsnummer, e-post och telefonnummer i separata kolumner. Om en kund har flera uppdrag registreras varje uppdrag på en egen rad i `Uppdrag`.

**2NF (andra normalformen)**  
Varje tabell har en primärnyckel som består av en enda kolumn. Kunduppgifterna beror på hela `KundID`, konsultuppgifterna på hela `KonsultID` och uppdragsuppgifterna på hela `UppdragsID`. Därför finns det inga beroenden av bara en del av en nyckel.

**3NF (tredje normalformen)**  
Det finns inga transitiva beroenden mellan kolumner som ligger utanför nycklarna. Kundens företagsnamn och kontaktuppgifter lagras i `Kunder`, medan konsultens namn och timpris lagras i `Konsulter`. `Uppdrag` använder `KundID` och `KonsultID` som främmande nycklar och lagrar uppdragets egna uppgifter i `Startdatum`, `Slutdatum` och `Rollbeskrivning`.

## DevSecOps-reflektion

**1. Sec – SQL-injektion**  
Jag skulle använda parametriserade SQL-frågor i webbapplikationen så att inmatningen skickas som ett parametervärde och behandlas som data. Webbappens databaskonto skulle bara ha de behörigheter det behöver och sakna behörighet att radera databasen.

**2. Ops – Sökning på organisationsnummer**  
Jag skulle skapa ett icke-klustrat index på `Kunder.KundOrgNr` så att SQL Server kan hitta en kund via organisationsnumret utan att läsa igenom hela kundtabellen. Ett index på `Uppdrag.KundID` skulle också hjälpa SQL Server att hitta kundens uppdrag när tabellerna kopplas ihop.
