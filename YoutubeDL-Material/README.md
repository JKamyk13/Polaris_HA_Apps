# YoutubeDL-Material

Dodatek uruchamia oficjalny obraz Docker YoutubeDL-Material w Home Assistant.
Obraz źródłowy obsługuje architektury `amd64` oraz `arm64` (w Home Assistant:
`amd64` i `aarch64`).

## Instalacja i dostęp

Zainstaluj dodatek z tego repozytorium i uruchom go. Interfejs jest dostępny
przyciskiem **Otwórz interfejs webowy** lub bezpośrednio pod adresem:

`http://<adres-IP-home-assistant-w-sieci-lokalnej>:8998/`

Port `8998` jest mapowany bezpośrednio na port aplikacji w kontenerze, więc
można łączyć się z nim z sieci lokalnej niezależnie od ingress Home Assistant.
Port hosta można zmienić w konfiguracji sieci dodatku.

## Dane

Dodatek używa wbudowanej bazy JSON, więc nie wymaga osobnego MongoDB.
Ustawienia i baza danych są przechowywane w konfiguracji dodatku. Pobrane
materiały i pliki subskrypcji trafiają do współdzielonego katalogu Media
Home Assistant:

- `media/audio/`
- `media/video/`
- `media/subscriptions/`
- `media/users/`

## Obraz

Dodatek bazuje na oficjalnym `tzahi12345/youtubedl-material:latest`.
W razie zmiany architektury lub problemów z pobieraniem obrazu sprawdź jego
dostępność w Docker Hub dla danej platformy.
