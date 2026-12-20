KLEIN CANADA V2.5 – Reservierungseingang und Web Push

Einrichtung (vor öffentlichem Betrieb):
1. Eigenes Supabase-Projekt öffnen. Im SQL Editor die mitgelieferte supabase.sql vollständig ausführen. Bestehende kc_events bleiben erhalten; die Statusspalte wird ergänzt.
2. ZIP entpacken und den gesamten Projektordner über ein Git-Repository mit Netlify verbinden (nicht nur public per Drag & Drop hochladen). Build: npm install; Publish: public; Functions: netlify/functions.
3. VAPID-Schlüssel einmal erzeugen: npm install, danach npm run keys. Schlüssel sicher aufbewahren. Nicht bei jedem Update neu erzeugen.
4. In Netlify unter Environment variables folgende Werte setzen, für Functions verfügbar:
   SUPABASE_URL = Projekt-URL
   SUPABASE_SERVICE_ROLE_KEY = serverseitiger Supabase service_role Schlüssel
   KC_ADMIN_TOKEN = langes zufälliges Betreiberpasswort (z.B. 32 zufällige Bytes)
   VAPID_PUBLIC_KEY = öffentlicher VAPID-Schlüssel
   VAPID_PRIVATE_KEY = privater VAPID-Schlüssel
   VAPID_SUBJECT = mailto: mit eigener gültiger Kontaktadresse
   Private Schlüssel niemals in HTML, Chat oder Git veröffentlichen.
5. Neu deployen. Auf dem Handy die HTTPS-Webseite öffnen, Menü Betreiber wählen und mit KC_ADMIN_TOKEN anmelden. Handy verbinden, Benachrichtigungen erlauben, Testnachricht senden. Auf iPhones gegebenenfalls zuvor zum Home-Bildschirm hinzufügen und von dort öffnen.
6. Eine Testreservierung über Startseite abschicken. Empfang prüfen, Betreiberliste öffnen, Status ändern, auf zweitem Gerät prüfen. Push enthält bewusst keine personenbezogenen Daten. Bestätigt/Abgelehnt sind interne Status; Gäste separat kontaktieren. Daten bleiben auch nach Wegwischen der Push-Nachricht erhalten.

Reservierungen werden erst nach erfolgreicher Serverantwort als übermittelt angezeigt. Eine fehlgeschlagene Push-Zustellung löscht keine gespeicherte Reservierung. Der Betreiberbereich lädt die Liste alle 30 Sekunden, solange er geöffnet und angemeldet ist. Kalenderdatum und Tag/Woche/Monat filtern die Liste. Gästebuch bleibt lokal wie in V2.4. Archivierung ist keine Löschung. Vor Livegang Datenschutz, Impressum, Aufbewahrung/Löschung, Spam-Schutz, Zugriffsrechte, Betriebskosten und echte Zustellung prüfen. Keine echten personenbezogenen Daten für Testzwecke verwenden.

V2.6: Admin-Sitzung 90 Tage per signiertem Secure/HttpOnly-Cookie. KC_ADMIN_TOKEN bleibt ausschließlich bei Netlify; starkes individuelles Passwort setzen, nicht im Repository. Abmelden löscht die lokale Sitzung, nicht die Push-Registrierung. Geräte können Push separat deaktivieren. Für öffentlichen Betrieb Login-Rate-Limit und Datenschutz prüfen. Keine Garantie für Push bei Offline-Gerät/OS-Sperren.
