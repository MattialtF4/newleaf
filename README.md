# New Leaf – Dein täglicher Begleiter

Eine kostenlose, private Habit-Tracking-App als **PWA** (Progressive Web App) für dein iPhone.
Kein Abo, keine Werbung. Alle Daten liegen lokal auf deinem Gerät – optional kannst du sie
mit einem kostenlosen Supabase-Konto in die Cloud synchronisieren (siehe unten).

## Was New Leaf kann

- **Onboarding mit Konto** (E-Mail + Passwort): Name angeben, Module wählen, los
- **Wählbarer Modul-Katalog** (16 Module): Zigaretten, Joints, Wasser, Training,
  Ernährung, Schlaf – plus Keine Drogen, Kein Alkohol, Kein Zucker, Kein Fastfood,
  Journaling, Koffein, Bildschirmzeit, Deepwork, Meditation, Lesen
- Drei Modul-Typen: **Tages-Check** (geschafft ja/nein), **Zähler mit Limit**,
  **Minuten mit Tagesziel** – Heute-Ansicht, Statistik und Verlauf passen sich an
- **Tagesziel-Ring** über alle aktiven Module + Rauchfrei-Streak
- **Statistik** über 7 oder 30 Tage mit Diagrammen, Limits und Zielen
- **Verlauf** aller Tage, **Backup-Export/-Import** als JSON-Datei
- Läuft **offline** dank Service Worker (nach dem ersten Login sperrt dich nichts aus)
- **Cloud-Sync** (Supabase): Tagesdaten, Ziele, Name und Modulauswahl werden über
  alle Geräte synchronisiert – offline-first, localStorage bleibt der lokale Cache

## Installation auf dem iPhone (einmalig, ~5 Minuten)

Eine PWA braucht eine HTTPS-Adresse. Der einfachste kostenlose Weg ist **GitHub Pages**:

1. Erstelle auf [github.com](https://github.com) ein kostenloses Konto (falls noch nicht vorhanden).
2. Erstelle ein neues **öffentliches** Repository, z. B. `newleaf`.
   - Hinweis: Der Code ist dann öffentlich sichtbar – **deine Tracking-Daten aber nie**, die bleiben nur auf deinem Handy.
3. Lade alle Dateien aus diesem Ordner hoch (`index.html`, `manifest.webmanifest`, `sw.js`, Ordner `icons/`).
   - Im Browser: Repository → „Add file" → „Upload files".
   - Oder mit Claude Code: `git init`, committen und pushen.
4. Gehe im Repository auf **Settings → Pages** und wähle unter „Branch" den Branch `main` (Ordner `/root`) → **Save**.
5. Nach 1–2 Minuten ist die App erreichbar unter:
   `https://DEIN-NUTZERNAME.github.io/newleaf/`
6. Öffne diese Adresse auf dem iPhone **in Safari**.
7. Tippe auf **Teilen (Quadrat mit Pfeil) → Zum Home-Bildschirm → Hinzufügen**.

Fertig! New Leaf liegt jetzt als App-Icon auf deinem Home-Bildschirm, startet im Vollbild und funktioniert auch offline.

## Cloud-Sync einrichten (optional, einmalig ~10 Minuten)

Ohne diese Schritte läuft New Leaf wie bisher rein lokal. Mit Cloud-Sync überleben
deine Daten das Löschen der Safari-Websitedaten und du kannst mehrere Geräte nutzen.

1. Kostenloses Projekt auf [supabase.com](https://supabase.com) anlegen (Region z. B. Frankfurt).
2. Im Dashboard unter **SQL Editor** den kompletten Inhalt von `supabase-schema.sql` ausführen
   (legt die Tabellen `days` und `goals` mit Row Level Security an).
3. Unter **Authentication → Sign In / Providers** den Schalter **Confirm email**
   ausschalten (die Anmeldung läuft per E-Mail + Passwort, ganz ohne Mail-Versand –
   Supabases eingebauter Mail-Dienst ist stark limitiert und Templates lassen sich
   ohne eigenen SMTP-Server nicht anpassen).
4. Unter **Project Settings → API Keys** die **Project URL** und den **publishable key**
   kopieren und in `index.html` oben bei `SUPABASE_URL` / `SUPABASE_ANON_KEY` eintragen.
5. Neu deployen (pushen). In der App unter **Mehr → Konto & Sync** einmal
   **„Konto erstellen"** mit E-Mail + Passwort, danach auf allen Geräten **„Anmelden"**.

**So funktioniert der Sync:** Die App schreibt weiterhin zuerst in den lokalen
Speicher (offline-first). Sobald du eingeloggt und online bist, werden geänderte
Tage automatisch hochgeladen und Änderungen von anderen Geräten geholt. Bei
Konflikten gewinnt pro Tag der neuere Stand. Der anon key ist öffentlich –
deine Daten schützt die Row Level Security (jeder Nutzer sieht nur seine eigenen Zeilen).

## Wichtig zu wissen

- **Daten & Privatsphäre:** Ohne Login werden alle Einträge nur im lokalen Speicher deines iPhones abgelegt und nichts wird hochgeladen. Mit aktiviertem Cloud-Sync liegen sie zusätzlich in deinem eigenen Supabase-Projekt.
- **Backups:** Unter *Mehr → Backup exportieren* kannst du deine Daten als JSON-Datei sichern (z. B. in die Dateien-App oder iCloud). Wenn du Safari-Websitedaten löschst oder die App vom Home-Bildschirm entfernst, sind die lokalen Daten weg – exportiere also regelmäßig.
- **Updates:** Änderst du den Code und pushst neu, lädt die App die neue Version beim nächsten Öffnen mit Internetverbindung. Erhöhe bei größeren Änderungen die Cache-Version in `sw.js` (`newleaf-v1` → `newleaf-v2`).

## Weiterentwicklung mit Claude Code

Die ganze App steckt bewusst in **einer Datei** (`index.html`) – ideal, um sie mit Claude Code weiterzubauen. Ein paar Ideen:

- Erinnerungen/Notizen pro Tag
- Kalender-Ansicht im Verlauf
- Wochenreport als Text
- Weitere Module (Meditation, Lesen, Koffein …) – Muster: `MODULE_COLORS`, Karte in `renderHeute()`, Chart in `renderStatistik()`

Beispiel-Prompt: *„Füge in index.html ein neues Tracking-Modul ‚Koffein' hinzu, gleiche Struktur wie das Wasser-Modul, Farbe Braun."*

## Dateien

| Datei | Zweck |
|---|---|
| `index.html` | Die komplette App (HTML, CSS, JS) |
| `manifest.webmanifest` | App-Metadaten für „Zum Home-Bildschirm" |
| `sw.js` | Service Worker – macht die App offline-fähig |
| `supabase-schema.sql` | Datenbank-Schema für den optionalen Cloud-Sync |
| `icons/` | App-Icons (180/192/512 px) |
