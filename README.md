# Farmaceutica: Sistema de Inteligencia de Negocios para el Sector Farmacéutico
El presente proyecto desarrolla un sistema de inteligencia de negocios (BI) diseñado para la optimización del análisis comercial en una agencia farmacéutica, integrando fuentes de datos heterogéneas y permitiendo el seguimiento del cumplimiento de metas y el desempeño de la fuerza de ventas.

**Autor:** Edder Gerardo Hernández Jiménez  
**Proyecto:** Trabajo final para la Certificación en PBI impartida por la Universidad Tecmilenio   
**Datos fuente:** Datos generados mediante Inteligencia Artificial

---

## 🎯 Objetivo General

Implementar una solución de inteligencia de negocios que centralice la información dispersa de la organización, permitiendo el monitoreo en tiempo real del cumplimiento de metas, el análisis del comportamiento de compra de los clientes.

---

## 📁 Estructura del Repositorio 

```text
Farmaceutica/
├── SQL/                      # Scripts para el modelado de datos
│   ├── BD_Farmaceutica.sql   # Script de creación de la base de datos
│   └── Importar_BD.sql       # Script de carga masiva de datos (CSV)
├── data/                     # Datos organizados por origen
│   ├── raw/                  # Archivos fuente originales (.csv)
│   └── metas/                # Carpeta con 32 archivos de metas para unión
├── dashboard/                # Proyecto de Power BI en formato .pbip
│   └── Analisis-farmacéutica.SemanticModel/
│       └── definition/
│           └── tables/
│               └── Medidas.tmdl  # Lógica DAX documentada y modular
├── doc/                      # Documentación técnica y arquitectura
└── README.md                 # Descripción y guía del proyecto
```
---
> ### 📌 **Notas Importantes**
>
> - 📊 Formato: Este proyecto utiliza el formato .pbip (Power BI Project) para permitir un control de versiones eficiente mediante Git.
>
> - 🛠️ Desarrollo: El modelo semántico y las medidas DAX se gestionan desde Visual Studio Code, permitiendo una edición más ágil y colaborativa.
>
> - 🚀 Despliegue: El dashboard está configurado para publicarse en PBI Service, utilizando un On-premises Data Gateway para mantener la conexión entre los datos locales (SQL/CSV) y la nube.  
>

---

## 🛠 Requerimientos técnicos

- Power BI Desktop (versión optimizada para .pbip)
- SQL Server 2019 o superior
- Visual Studio Code (con la extensión de Power BI Project)
- On-premises Data Gateway (instalado y configurado)


