# language: de

@original @basis
Funktionalität: Stammdaten der Schützen
  Als Vereinsmitarbeiter
  möchte ich Schützen und deren Teilnahmeinformationen verwalten,
  damit alle Daten für Einteilung und Wertung vorhanden sind.

  Grundlage:
    Angenommen die LibreOffice-Base-Anwendung TruderRinge ist geöffnet
    Und die Schützendatenbank ist verbunden

  Szenario: Neuen Schützen erfassen
    Wenn ich einen neuen Schützen erfasse
    Dann muss ich Vorname, Nachname, Geburtsdatum und Geschlecht angeben
    Und ich kann eine achtstellige Passnummer eingeben
    Und ich kann die Disziplin Luftgewehr auswählen
    Und ich kann die Disziplin Luftpistole auswählen
    Und ich kann die Fleischberechtigung LG oder LP auswählen
    Und ich kann Hilfsmittel auswählen
    Und ich kann den Schützen als aktiv kennzeichnen

  Szenario: Unvollständige Stammdaten ablehnen
    Wenn Vorname oder Nachname fehlt
    Oder das Geburtsdatum fehlt
    Oder kein Geschlecht ausgewählt wurde
    Dann wird der Schütze nicht gespeichert
    Und es wird ein eindeutiger Hinweis ausgegeben

  Szenario: Achtstellige Passnummer verlangen
    Wenn ich eine Passnummer eingebe
    Dann muss sie genau acht Stellen lang sein
    Und sie darf nicht bereits einem anderen Schützen zugeordnet sein

  Szenario: Temporäre Passnummer vergeben
    Wenn keine Passnummer bekannt ist
    Dann wird eine temporäre Nummer beginnend mit 9 vergeben
    Und die Nummer wird aus der höchsten vorhandenen temporären Nummer minus eins abgeleitet
    Oder es wird 99999999 verwendet, wenn noch keine temporäre Nummer vorhanden ist

  Szenario: Stammdaten speichern
    Wenn alle Pflichtangaben gültig sind
    Dann wird der Schütze in der Tabelle Schuetzen gespeichert
    Und die Passnummer wird als SchuetzenID geführt

  Szenario: Laufende Saison nach Erfassung berücksichtigen
    Wenn eine laufende Saison vorhanden ist
    Dann fragt das System nach, ob eine Klasseneinteilung durchgeführt werden soll

@original @saison
Funktionalität: Verwaltung der Saison
  Als Vereinsmitarbeiter
  möchte ich Jahres-Saisons beginnen, abschließen, löschen und auswerten,
  damit der Vereinsbetrieb jahresbezogen abläuft.

  Grundlage:
    Angenommen die Schützendatenbank ist verbunden

  Szenario: Neue Saison beginnen
    Wenn keine laufende Saison vorhanden ist
    Dann wird die aktuelle Jahreszahl als Vorschlag für die Saison verwendet
    Wenn ich eine noch nicht vorhandene Saison bestätige
    Dann wird die Saison mit aktiver Markierung angelegt
    Und die LG- und LP-Auswertung werden zunächst auf nicht durchgeführt gesetzt

  Szenario: Neue Saison kann nur einmal angelegt werden
    Wenn die eingegebene Saison bereits existiert
    Dann wird die Saison nicht erneut angelegt
    Und der Benutzer erhält einen Hinweis

  Szenario: Beginn einer neuen Saison verhindern
    Wenn bereits eine laufende Saison existiert
    Dann kann keine weitere Saison begonnen werden
    Bis die laufende Saison abgeschlossen wurde

  Szenario: Jugendjahrgang automatisch festlegen
    Wenn eine neue Saison begonnen wird
    Dann wird das aktuelle Jahr minus 17 als Jugendjahrgang gespeichert
    Und die Jahrgangsangabe wird bei aktiven Jugendklassen aktualisiert

  Szenario: Saison temporäre Preisdaten zurücksetzen
    Wenn eine neue Saison begonnen wird
    Dann werden Fleischpreis-Anzahlen, Fleischpreise, Geldpreisberichte und temporäre Preisdaten geleert

  Szenario: Saison nur nach beiden Disziplinauswertungen abschließen
    Wenn ich eine laufende Saison abschließen möchte
    Dann muss die LG-Auswertung durchgeführt sein
    Und die LP-Auswertung muss durchgeführt sein
    Sonst wird der Abschluss abgewiesen

  Szenario: Vorjahresschnitte beim Saisonabschluss übertragen
    Wenn die beiden Saisonauswertungen abgeschlossen sind
    Und ich den Saisonabschluss bestätige
    Dann werden die bisherigen Vorjahresschnitte LG und LP archiviert
    Und die aktuellen Jahresschnitte werden als neue Vorjahresschnitte übernommen

  Szenario: Enddatum und Abschlussstatus setzen
    Wenn die Saison abgeschlossen wird
    Dann wird das Datum des letzten Schießtags als Saisonende gespeichert
    Und die Saison wird als nicht aktiv markiert

  Szenario: Laufende Saison zum Testen löschen
    Wenn ich die laufende Saison lösche
    Und ich die Sicherheitsabfrage bestätige
    Dann werden die saisonbezogenen Einteilungen, Ergebnisse, Preisdaten und Auswertungen gelöscht

@original @klassen
Funktionalität: Klasseneinteilung und Schützennummern
  Als Vereinsmitarbeiter
  möchte ich aktive Schützen in LG-/LP-Klassen einteilen,
  damit Schießnummern und Wertungen korrekt zugeordnet sind.

  Grundlage:
    Angenommen eine laufende Saison ist vorhanden

  Szenario: Bestehende Klasseneinteilung ersetzen
    Wenn eine Klasseneinteilung für die laufende Saison bereits existiert
    Und noch kein Schießtag begonnen wurde
    Dann kann ich die vorhandenen LG-/LP-Einteilungen löschen und neu durchführen

  Szenario: Klasseneinteilung nach begonnenem Schießtag sperren
    Wenn für die laufende Saison bereits ein Schießtag existiert
    Dann darf die Klasseneinteilung nicht mehr verändert werden

  Szenario: Luftgewehr-Klassen einteilen
    Wenn aktive LG-Klassen vorhanden sind
    Dann werden aktive männliche Schützen, Damen, Jugendliche, Hilfsmittel-Schützen und die übrigen aktiven LG-Schützen gemäß Klassenmerkmalen eingeteilt
    Und die Schützennummern beginnen bei 1

  Szenario: Luftpistole-Klassen einteilen
    Wenn aktive LP-Klassen vorhanden sind
    Und ich die LP-Klasseneinteilung auswähle
    Dann werden die aktiven LP-Schützen eingeteilt
    Und die Schützennummern beginnen bei 81

  Szenario: Jugendklasse anhand des Jahrgangs bestimmen
    Wenn eine aktive Jugendklasse konfiguriert ist
    Dann werden Schützen mit Geburtsjahr größer oder gleich dem Klassenjahrgang der Jugendklasse zugeordnet

  Szenario: Damenklasse berücksichtigen
    Wenn eine aktive Damenklasse vorhanden ist
    Dann werden geeignete weibliche Schützen in diese Klasse eingeteilt

  Szenario: Hilfsmittelklasse berücksichtigen
    Wenn eine aktive Hilfsmittelklasse vorhanden ist
    Dann werden Schützen mit Hilfsmitteln in die entsprechende Sonderklasse eingeteilt

  Szenario: Einteilung nach Vorjahresschnitt durchführen
    Wenn mehrere normale Klassen vorhanden sind
    Dann werden die aktiven Schützen nach Vorjahresschnitt und Klassenvorgaben zugeordnet
    Und die Anzahl der Schützen je Klasse wird aktualisiert

  Szenario: Klasseneinteilung drucken und als PDF speichern
    Wenn die LG- oder LP-Klasseneinteilung abgeschlossen ist
    Dann wird ein Klassenbericht erzeugt
    Und er wird als PDF abgelegt

  Szenario: Fleischanteil je Klasse einteilen
    Wenn die Fleischberechtigung und die Anzahl der Fleischpreise je Klasse festgelegt sind
    Dann wird jedem berechtigten aktiven Schützen ein Fleischpreisanteil zugeordnet
    Und die Anzahl der verfügbaren Fleischpreise wird ausgegeben

@original @schiesstag
Funktionalität: Schießtag beginnen
  Als Schießleiter
  möchte ich einen neuen Schießtag für die laufende Saison eröffnen,
  damit Ergebnisse nur für einen gültigen Tag erfasst werden.

  Grundlage:
    Angenommen eine laufende Saison ist vorhanden

  Szenario: Schießtag mit laufender Nummer und Datum erzeugen
    Wenn ich einen neuen Schießtag beginne
    Dann wird die nächste laufende Schießtagnummer verwendet
    Und das heutige Datum wird gespeichert

  Szenario: Doppelte Eröffnung desselben Tages verhindern
    Wenn für die laufende Saison ein Schießtag bereits dasselbe Datum hat
    Dann wird keine weitere Eröffnung zugelassen

  Szenario: Fleischstatus je Schützenklasse festlegen
    Wenn die Fleischpreisrestbestände je Klasse bekannt sind
    Dann kann ich für jede Klasse auswählen, ob an diesem Schießtag Fleisch geschossen wird
    Und Klassen ohne restliche Fleischpreise werden gesperrt

  Szenario: Gesamt-Fleischstatus ableiten
    Wenn mindestens eine Klasse Fleisch geschossen hat
    Dann wird der Schießtag als Fleischschießtag markiert
    Sonst wird er als normaler Schießtag markiert

  Szenario: Fleischrestbestand reduzieren
    Wenn eine Klasse am Schießtag Fleisch schießt
    Dann wird die Anzahl ihrer verbleibenden Fleischpreise um eins reduziert

  Szenario: Schießtag in der Saison speichern
    Wenn ich einen Schießtag bestätige
    Dann wird er in der Saison mit Datum und Fleischstatus gespeichert
    Und bei der ersten Nummer wird das Saisonbeginn-Datum gesetzt

@original @erfassung
Funktionalität: LG- und LP-Schießresultate erfassen
  Als Schießleiter
  möchte ich Ergebnisse nach der Klassennummer erfassen,
  damit Serien, Jahresschnitt, Pokalwerte und Teiler gespeichert werden.

  Grundlage:
    Angenommen eine laufende Saison und ein Schießtag für das heutige Datum existieren

  Szenario: LG-Ergebnis erfassen
    Wenn ich eine LG-Schützennummer eingebe
    Dann wird der zugehörige Schütze gesucht
    Und ich kann entsprechend seiner Klasse die vorgesehenen Serien erfassen

  Szenario: LP-Ergebnis erfassen
    Wenn ich eine LP-Schützennummer eingebe
    Dann wird der zugehörige Schütze gesucht
    Und ich kann entsprechend seiner Klasse die vorgesehenen Serien erfassen

  Szenario: Unbekannte oder nicht zugeordnete Nummer ablehnen
    Wenn die eingegebene LG- oder LP-Nummer in der laufenden Saison nicht vergeben ist
    Dann wird das Ergebnis nicht erfasst
    Und eine Fehlermeldung wird angezeigt

  Szenario: Zweite Erfassung desselben Schützen verhindern
    Wenn für denselben Schützen und Schießtag schon ein Ergebnis existiert
    Dann wird eine erneute Erfassung abgewiesen

  Szenario: Serienergebnisse summieren
    Wenn ich alle Serien erfasse
    Dann werden fehlende Eingaben als null behandelt
    Und die Seriewerte werden zum Tagesergebnis summiert

  Szenario: Aktuellen Durchschnitt berechnen
    Wenn ein Schütze bereits Ergebnisse in der laufenden Saison hat
    Dann wird sein aktueller Durchschnitt aus allen bisherigen Ergebnissen einschließlich des neuen Tagesergebnisses berechnet

  Szenario: Vorjahresschnitt-Hinweis anzeigen
    Wenn das aktuelle Tagesergebnis unter dem Vorjahresschnitt liegt
    Dann wird ein Warnhinweis zum Jahresschnitt angezeigt

  Szenario: Schnapszahl anzeigen
    Wenn das Tagesergebnis 333 beträgt
    Dann wird ein besonderer Hinweis für die Schnapszahl ausgegeben

  Szenario: Pokalteiler erfassen
    Wenn ein Teiler eingegeben wird
    Dann muss der Wert im zulässigen Bereich liegen
    Oder ich muss einen außergewöhnlichen Wert ausdrücklich bestätigen oder korrigieren

  Szenario: Zweites Programm erfassen
    Wenn für die Erfassung ein zweites Programm vorgesehen ist
    Dann kann ein eigener Teiler dafür eingegeben werden
    Und außergewöhnliche Werte werden wie beim Pokal bestätigt oder korrigiert

  Szenario: Pokalteiler bei Fleischschießen auslassen
    Wenn der Schießtag für den Schützen als Fleischschießen gilt
    Dann wird kein Pokalteiler erfasst

@original @tagesauswertung
Funktionalität: LG-/LP-Tagesauswertung
  Als Auswerter
  möchte ich die Ergebnisse eines Schießtags berechnen,
  damit Tageslisten, Ranglisten, Geldpreise und Fleischpreise entstehen.

  Grundlage:
    Angenommen die laufende Saison und der aktuelle Schießtag sind vorhanden

  Szenario: Tagesauswertung bestätigen
    Wenn ich die Tagesauswertung starte
    Dann muss ich die Auswertung des ausgewählten Schießtags bestätigen

  Szenario: Vorherige Tagesauswertung zurücksetzen
    Wenn für den Schießtag bereits Geldpreise berechnet wurden
    Dann werden LG-/LP-Geldpreise und Berichtsdaten für diesen Schießtag neu berechnet
    Und bestehende Fleischpreiszuordnungen des Schießtags werden zurückgesetzt

  Szenario: LG-Tagesergebnisse ausgeben
    Wenn die LG-Ergebnisse ausgewertet werden
    Dann werden Tagesergebnisse und LG-Rangliste erzeugt
    Und beide Berichte werden als PDF abgelegt

  Szenario: LP-Tagesergebnisse ausgeben
    Wenn am Schießtag LP-Ergebnisse vorhanden sind
    Dann werden Tagesergebnisse und LP-Rangliste erzeugt
    Und beide Berichte werden als PDF abgelegt

  Szenario: Keine LP-Ergebnisse melden
    Wenn am Schießtag keine LP-Ergebnisse vorhanden sind
    Dann wird dies als Hinweis ausgegeben

  Szenario: Geldpreise aus Serie und Teiler berechnen
    Wenn ein Tagesergebnis ausgewertet wird
    Dann werden Platzierungen nach Serie und Teiler berücksichtigt
    Und die Geldpreise werden aus Anzahl, Platzierung, Einlage und Jugendstatus berechnet

  Szenario: Fleischpreise am Fleischschießtag verteilen
    Wenn der Schießtag Fleisch geschossen wurde
    Dann werden Fleischpreise der ersten, zweiten und dritten Platzierung nach Klasse vergeben
    Und Saisonfleischpreise werden aktualisiert
    Und nicht zu vergebende Preise werden bei Bedarf zufällig vergeben

  Szenario: Tagesauswertung abschließen
    Wenn alle vorhandenen LG-/LP-Daten und optionalen Fleischdaten ausgewertet sind
    Dann werden die Berichte erzeugt
    Und die Tagesauswertung wird als abgeschlossen bestätigt

@original @besonderewertungen
Funktionalität: Besondere Wettkämpfe erfassen
  Als Vereinsmitarbeiter
  möchte ich Königsschiessen, Schmankerlpokal und zusätzliche Pokalwerte erfassen,
  damit diese in der Saisonauswertung verfügbar sind.

  Szenario: Königsschiessen erfassen
    Wenn eine laufende Saison vorhanden ist
    Dann kann ich für eine LG- oder LP-Schützennummer einen Teiler erfassen
    Und LG wird durch Nummern bis 80, LP durch Nummern ab 81 ausgewählt
    Und derselbe Schütze kann für dieselbe Saison nur einmal erfasst werden

  Szenario: Schmankerlpokal erfassen
    Wenn eine laufende Saison vorhanden ist
    Dann kann ich für eine LG- oder LP-Schützennummer einen Schmankerlpokal-Teiler erfassen
    Und Jugendstatus und Klasse werden mit dem Ergebnis gespeichert
    Und dieselbe Nummer kann pro Saison nur einmal erfasst werden

  Szenario: Teiler bei Sonderwertung bestätigen
    Wenn ein Teiler 0,0 oder größer als 999,9 beträgt
    Dann muss ich diesen außergewöhnlichen Wert ausdrücklich bestätigen
    Oder ich kann ihn korrigieren

@original @saisonauswertung
Funktionalität: Saisonauswertung
  Als Vereinsauswerter
  möchte ich alle saisonbezogenen Wertungen ausführen,
  damit Meister-, Pokal-, Wanderpokal- und Preislisten entstehen.

  Grundlage:
    Angenommen eine laufende Saison ist vorhanden

  Szenario: Vollständigkeit der Daten prüfen
    Wenn ich die Saisonauswertung starte
    Dann wird geprüft, ob für jeden angelegten LG-Schießtag Ergebnisse vorhanden sind
    Und bei fehlenden Ergebnissen wird die Auswertung abgewiesen

  Szenario: LG- und optional LP-Auswertung auswählen
    Wenn die LG-Daten vollständig sind
    Dann wird ein Auswahlmenü für die LG-Saisonauswertung angezeigt
    Und bei vorhandenen LP-Ergebnissen wird zusätzlich die LP-Auswertung angezeigt

  Szenario: Königswertung berechnen
    Wenn die Königswertung ausgewählt wird
    Dann werden die Teiler nach der Klasse sortiert
    Und normale und Jugendteilnehmer werden getrennt ausgewertet

  Szenario: Vereinsmeisterschaft berechnen
    Wenn die Vereinsmeisterwertung ausgewählt wird
    Dann werden Jahresschnitt, Vorjahresschnitt und Differenz je Schützenklasse ausgewertet

  Szenario: Saison-Geldpreise berechnen
    Wenn die Geldpreisauswertung ausgewählt wird
    Dann werden die Geldpreise aus den saisonbezogenen Platzierungen zusammengeführt

  Szenario: Pokalteiler auswerten
    Wenn die Pokalteiler-Auswertung ausgewählt wird
    Dann werden die Teiler je Klasse und Platz sortiert

  Szenario: Schmankerlpokal auswerten
    Wenn die Schmankerlpokal-Auswertung ausgewählt wird
    Dann werden die erfassten Teiler je Klasse und Jugendstatus ausgewertet

  Szenario: Diepold-Wanderpokal auswerten
    Wenn die Diepold-Auswertung für LG ausgewählt wird
    Dann werden die besten Teiler aus Pokal oder zweitem Programm ausgewertet
    Und normale und Jugendteilnehmer werden getrennt behandelt

  Szenario: Theo-Röhrner-Wanderpokal auswerten
    Wenn die Theo-Röhrner-Auswertung ausgewählt wird
    Dann werden Teilnahmen je Schießtag ausgewertet
    Und Platzierungen werden aus Anzahl der Tage und Alter je Schütze gebildet

  Szenario: Neuberechnung vorheriger Ergebnisdaten ermöglichen
    Wenn eine Saisonauswertungskomponente erneut ausgewählt wird
    Dann werden ihre vorherigen Ergebnisdaten zurückgesetzt
    Und die Auswertung wird neu berechnet

@original @berichte
Funktionalität: Berichte und PDF-Ausgabe
  Als Vereinsmitarbeiter
  möchte ich reproduzierbare PDF-Berichte erzeugen,
  damit Tagesabläufe und Saisonwerte archiviert werden.

  Szenario: Tagesberichte erzeugen
    Wenn eine LG- oder LP-Tagesauswertung abgeschlossen wird
    Dann werden Tagesergebnisse und Ranglisten als PDF gespeichert

  Szenario: Fleischpreisberichte erzeugen
    Wenn ein Fleischschießtag ausgewertet wurde
    Dann werden der Tages-Fleischpreisbericht und der Saison-Fleischpreisbericht gespeichert

  Szenario: Klasseneinteilungsberichte erzeugen
    Wenn LG- oder LP-Klasseneinteilung abgeschlossen wurde
    Dann werden die zugehörigen PDF-Berichte gespeichert

  Szenario: Saisonsonderwertungen exportieren
    Wenn eine Saisonauswertung abgeschlossen wurde
    Dann können Königsschiessen, Vereinsmeister, Geldpreise, Pokalteiler, Schmankerlpokal sowie Diepold- und Röhrner-Wanderpokal als PDF exportiert werden

  Szenario: Schützenliste erzeugen
    Wenn eine laufende Saison vorhanden ist
    Dann werden alle aktiven Schützen in die Schützenliste übernommen
    Und ihre LG- und LP-Schützennummern werden aus der laufenden Klasseneinteilung ergänzt

  Szenario: Individuelle Schützenberichte erzeugen
    Wenn ich die Schützenberichte LG und LP auslöse
    Dann werden für jeden eingeteilten Schützen Vereinsmeister-, Jahresschnitt-, Preis-, Fleisch-, Pokal- und Wanderpokalwerte zusammengeführt
    Und beide Disziplinberichte werden als PDF abgelegt

  Szenario: Saisonabschlussberichte archivieren
    Wenn der Saisonabschluss durchgeführt wurde
    Dann kann ein Abschlussbericht mit Deckblatt für die Saison erzeugt und archiviert werden

  Szenario: Dateinamen nach Saison, Schießtag und Berichtstyp bilden
    Wenn ein Tagesbericht erzeugt wird
    Dann enthält der Dateiname Saison, zweistellige Schießtagnummer, Berichtstyp und Datum
    Wenn ein Saisonbericht erzeugt wird
    Dann enthält der Dateiname Saison und Berichtstyp

@poC @mitglieder
Funktionalität: Mitgliederverwaltung im Web-PoC
  Als Vereinsmitarbeiter
  möchte ich Mitglieder über das Web-Frontend verwalten,
  damit Stammdaten dauerhaft in der SQLite-Datenbank gespeichert sind.

  Grundlage:
    Angenommen das FastAPI-Backend ist erreichbar
    Und das Angular-Frontend ist geöffnet

  Szenario: Vereinsübersicht anzeigen
    Wenn ich die Anwendung öffne
    Dann sehe ich die Anzahl aller Mitglieder
    Und ich sehe die Anzahl aktiver Mitglieder

  Szenario: Neues Mitglied mit eigener Mitgliedsnummer erfassen
    Wenn ich ein neues Mitglied mit gültigen Daten erfasse
    Dann wird das Mitglied mit Status 201 dauerhaft gespeichert
    Und es erscheint in der sortierten Mitgliederliste

  Szenario: Neues Mitglied erhält temporäre Mitgliedsnummer
    Wenn ich ein neues Mitglied ohne Mitgliedsnummer speichere
    Dann vergibt das Backend eine verfügbare achtstellige Nummer beginnend bei 99999999

  Szenario: Ungültige Mitgliedsnummer ablehnen
    Wenn eine Mitgliedsnummer nicht genau acht Ziffern enthält
    Dann wird das Mitglied nicht gespeichert

  Szenario: Doppelte Mitglieds- oder DISAG-Nummer ablehnen
    Wenn eine Mitgliedsnummer oder DISAG-Startnummer bereits vergeben ist
    Dann antwortet das Backend mit einem Konflikt
    Und der Benutzer erhält die entsprechende Konfliktmeldung

  Szenario: Vorname und Nachname validieren
    Wenn Vor- oder Nachname leer oder nur aus Leerzeichen besteht
    Dann wird das Mitglied nicht gespeichert

  Szenario: Mitgliedsdaten bearbeiten
    Wenn ich ein vorhandenes Mitglied bearbeite
    Dann werden nur die übermittelten Änderungen auf das Mitglied angewendet
    Und doppelte Mitglieds- oder DISAG-Nummern bleiben ausgeschlossen

  Szenario: Mitglied aktivieren oder deaktivieren
    Wenn ich den Status eines Mitglieds ändere
    Dann wird das Mitglied im Bestand als aktiv oder inaktiv angezeigt

  Szenario: Mitgliederbestand durchsuchen
    Wenn ich einen Namen oder eine Mitglieds- beziehungsweise DISAG-Nummer eingebe
    Dann werden nur Mitglieder angezeigt, deren Stammdaten zur Suche passen

@poC @import
Funktionalität: WMK-Dateiimport im Web-PoC
  Als Vereinsmitarbeiter
  möchte ich WM-Shot-Dateien prüfen und importieren,
  damit reale Wertungsschüsse in die lokale Datenbank übernommen werden.

  Grundlage:
    Angenommen das Backend und der WMK-Importbereich sind erreichbar

  Szenario: Keine Datei auswählen
    Wenn ich die Vorschau starte, ohne eine Datei auszuwählen
    Dann wird keine Backend-Anfrage gestartet
    Und ich werde aufgefordert, zuerst eine WMK-Datei auszuwählen

  Szenario: Dateigröße begrenzen
    Wenn eine WMK-Datei größer als 50 MB ist
    Dann wird die Datei abgewiesen
    Und der Import erhält den Status 413

  Szenario: SQLite-WMK-Datei prüfen
    Wenn eine ausgewählte Datei keine SQLite-Headerkennung besitzt
    Dann wird sie mit Status 422 als nicht lesbare WMK-Datei abgewiesen

  Szenario: WMK-Inhalt lesen
    Wenn die WMK-Datei nicht die erwarteten Tabellen oder Spalten enthält
    Dann wird der Lesefehler als Status 422 gemeldet

  Szenario: Keine Wertungsschüsse melden
    Wenn eine gültige WMK-Datei keine Schüsse mit IsProbe gleich 0 enthält
    Dann wird der Import mit einer entsprechenden Fehlermeldung abgewiesen

  Szenario: Vorschau mit bekannten Schützennummern
    Wenn alle DISAG-Startnummern der WMK-Datei Mitgliedern zugeordnet sind
    Dann zeigt die Vorschau die Anzahl aller Wertungsschüsse
    Und sie zeigt die Anzahl unterschiedlicher Startnummern
    Und der Import kann bestätigt werden

  Szenario: Vorschau mit unbekannten Schützennummern
    Wenn eine oder mehrere DISAG-Startnummern keinem Mitglied zugeordnet sind
    Dann listet die Vorschau diese Nummern auf
    Und der Import wird gesperrt

  Szenario: Probe- und Übungsschüsse ausschließen
    Wenn die WMK-Datei Probeschüsse enthält
    Dann werden sie nicht in die Vorschau und nicht in den Import übernommen

  Szenario: Schießdatum vor Import prüfen
    Wenn ich einen Import ohne Schießdatum bestätige
    Dann wird der Import nicht gestartet
    Und ich werde zur Auswahl eines Datums aufgefordert

  Szenario: Import mit bekannten Schützennummern
    Wenn eine Vorschau nur bekannte DISAG-Startnummern enthält
    Und ich ein Schießdatum gewählt habe
    Dann werden Schussnummer, Ringe, Zehntel und Teiler gespeichert
    Und der Import meldet die Anzahl der übernommenen Schüsse

  Szenario: Import eines unbekannten Schützen sperren
    Wenn beim Import eine DISAG-Startnummer keinem Mitglied zugeordnet ist
    Dann wird der Schuss abgewiesen
    Und der Importbericht enthält Startnummer, Schussnummer und Grund

  Szenario: Fehlerhaften Import vollständig zurückrollen
    Wenn mindestens ein Schuss beim Import abgelehnt wird
    Dann werden keine Schüsse aus diesem Import übernommen
    Und die Importliste enthält alle Ablehnungsgründe

  Szenario: Datei nach Vorschau löschen
    Wenn Vorschau oder Import beendet ist
    Dann wird die temporäre Datei serverseitig gelöscht

@poC @wertungen
Funktionalität: PoC-Ergebnislisten
  Als Benutzer
  möchte ich die vereinfachten Fleischpreis- und Pokalwerte sehen,
  damit der technische Datenfluss sichtbar geprüft werden kann.

  Szenario: Fleischpreis-PoC-Liste laden
    Wenn ich den Bereich Ergebnisse öffne
    Dann lädt das Frontend alle verarbeiteten Schüsse mit der Kategorie Fleischpreis
    Und die Liste zeigt Mitglied, Klasse, Schussnummer und Teiler

  Szenario: Pokal-PoC-Liste laden
    Wenn ich den Bereich Ergebnisse öffne
    Dann lädt das Frontend alle verarbeiteten Schüsse mit der Kategorie Pokal
    Und sie werden je Mitglied zu Gesamt-Ringen, Zehnteln und Schussanzahl zusammengeführt

  Szenario: PoC-Listen aktualisieren
    Wenn ich Aktualisieren betätige
    Dann werden beide Listen erneut vom Backend geladen

  Szenario: PoC-Ergebnisse als nicht freigegeben kennzeichnen
    Wenn ich die Ergebnislisten sehe
    Dann wird erklärt, dass sie nicht die bestätigten Vereinsregeln repräsentieren
    Und keine offizielle Platzierung oder Preisvergabe wird daraus abgeleitet

@poC @status
Funktionalität: Entwicklungsstatus sichtbar machen
  Als Benutzer
  möchte ich sehen, welche Bereiche nur geplant oder bereits angebunden sind,
  damit ich keine nicht implementierten Funktionen als verfügbar betrachte.

  Szenario: Noch nicht implementierte Bereiche kennzeichnen
    Wenn ich Saison und Klassen, Schießtage oder Berichte öffne
    Dann sehe ich einen Hinweis auf die fehlende Backend-Anbindung

  Szenario: Backend-Verfügbarkeit anzeigen
    Wenn das Backend erreichbar ist
    Dann wird der API-Status im Frontend als verfügbar geführt
    Wenn das Backend nicht erreichbar ist
    Dann werden Ladefehler für Mitglieder und Ergebnislisten angezeigt
