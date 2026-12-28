# Trastienda

Parte operativa de una cadena de hogar y bricolaje (web, app y 8 tiendas), hecha para practicar ingeniería de datos: base PostgreSQL, API REST, ficheros del día y eventos. Se arranca sin leer su código; necesitas Docker.

Es la aplicación de práctica del curso «Data Engineer» de Wayver. Se clona dentro de tu repositorio `datos-trastienda`, con `trastienda/` y `export/` en el `.gitignore`:

```
git clone https://github.com/JP-Aceves/trastienda
mkdir -p export
```


- **Arrancar:** `docker compose -f trastienda/compose.yaml up -d --wait` (base en `localhost:47300`, API en `http://localhost:47301/api/v1`, contrato en `/api/v1/openapi.yaml`). **Parar y borrar todo:** `docker compose -f trastienda/compose.yaml down -v`.
- **Credenciales de prueba:** usuario, contraseña y base `trastienda`; token `tk_prueba_trastienda_2026` (`Authorization: Bearer …`). Están en `.env.example`; no son claves reales.
- **Fecha simulada:** `docker compose -f trastienda/compose.yaml exec api trastienda hoy`. Avanzarla: `… exec api trastienda avanzar --dias 1`. Volver al 2026-10-31: `… exec api trastienda reiniciar`.
- **Exportar un día** a `export/AAAA-MM-DD/`: `… exec api trastienda exportar --dia 2026-11-01`. Histórico para Spark: `… exec api trastienda historico --escala 10`.
- **Ajustes** (variables de `.env.example`): `TRASTIENDA_DEFECTOS=no` quita los defectos, `TRASTIENDA_INESTABLE=si` hace que la API falle de vez en cuando, y los puertos y la red se cambian si 47300, 47301 o `de-trastienda` están ocupados.

`servidor/trastienda.pyz` es el servidor ya compilado: Trastienda se consulta desde fuera. Licencia MIT, en `LICENSE`; las de sus dependencias, en `LICENCIAS-DE-TERCEROS.txt`.
