# HealthCost Analytics

TP final del Bootcamp Data & Cloud de Devlights.

Uso el dataset de Synthea (historias clinicas simuladas). Con un ETL en Python cargo la base transaccional en el schema `public`, despues armo un modelo estrella en `analytics` y lo muestro en un dashboard de Metabase. Todo queda desplegado en AWS (S3, RDS y EC2).

## Que hay

| Carpeta | Que tiene |
|---|---|
| `notebooks/01_etl.ipynb` | lee los csv de Synthea, los limpia y los carga en `public` |
| `sql/01_public.sql` | tablas de `public` (lo corre el notebook) |
| `sql/02_analytics.sql` | modelo estrella en el schema `analytics` |
| `sql/03_validaciones.sql` | controles de que los totales cierran |
| `sql/04_prediccion.sql` | regresion lineal y alerta para 2020 |
| `metabase/crear_dashboard.py` | arma el dashboard de 5 pestañas con la API de Metabase |
| `docs/` | informe (puntos a al e) y diagrama |

## Correrlo en local

1. Copiar `.env.sample` a `.env` y completar las contraseñas. Si el 5432 esta ocupado, cambiar `POSTGRES_PORT`.
2. Bajar la muestra de Synthea (abril 2020) y dejar los csv en `raw_data/`:
   https://synthetichealth.github.io/synthea-sample-data/downloads/synthea_sample_data_csv_apr2020.zip
3. `pip install -r requirements.txt`
4. `docker compose up -d`
5. Correr el notebook `notebooks/01_etl.ipynb`.
6. Correr `sql/02_analytics.sql`, `sql/03_validaciones.sql` y `sql/04_prediccion.sql`.
7. `python metabase/crear_dashboard.py`

El `.env` y `raw_data/` no se suben.
