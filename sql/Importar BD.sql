USE BD_Farmaceutica

BULK INSERT Dim_Calendario
FROM 'C:\data\Dim_Calendario.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);

BULK INSERT Dim_Agentes
FROM 'C:\data\Dim_Agentes.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);

BULK INSERT Dim_Clientes
FROM 'C:\data\Dim_Clientes.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);

BULK INSERT Dim_Productos
FROM 'C:\data\Dim_Productos.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);

delete from Fact_Ventas

BULK INSERT Fact_Ventas
FROM 'C:\data\Fact_Ventas.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);

BULK INSERT Fact_Metas
FROM 'C:\data\Fact_Metas.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,        
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n', 
    CODEPAGE = '65001',   
    TABLOCK               
);