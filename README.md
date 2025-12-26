# NoFLaY API

API Flask avec base de données MySQL pour WHOIS et demandes de démo.

## Installation

```bash
cd api
pip install -r requirements.txt
```

## Configuration MySQL

La base de données sera créée automatiquement au démarrage de l'API.

**Ou manuellement:**
```bash
mysql -u root -p < init_db.sql
```

## Démarrage

```bash
python whois_api.py
```

L'API sera accessible sur http://localhost:5000

## Accès MySQL CLI

```bash
mysql -u root -p noflay_db
```

**Commandes utiles:**
```sql
-- Voir toutes les demandes
SELECT * FROM demo_requests;

-- Compter les demandes
SELECT COUNT(*) FROM demo_requests;

-- Demandes récentes
SELECT * FROM demo_requests ORDER BY created_at DESC LIMIT 10;
```

## Endpoints

| Méthode | URL | Description |
|---------|-----|-------------|
| POST | /api/demo-request | Soumettre une demande |
| GET | /api/demo-requests | Lister les demandes |
| POST | /api/whois | Info WHOIS d'un domaine |
| GET | /api/health | État de l'API |
