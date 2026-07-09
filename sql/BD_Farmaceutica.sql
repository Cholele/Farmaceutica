
CREATE DATABASE BD_Farmaceutica


USE BD_Farmaceutica

-- 1. Tabla de Calendario
CREATE TABLE [dbo].[Dim_Calendario](
	[DateKey] [varchar](8) PRIMARY KEY,
	[Year] [int] NULL,
	[Semestre] [int] NULL,
	[Cuatrimestre] [int] NULL,
	[Trimestre] [int] NULL,
	[Bimestre] [int] NULL,
	[Month] [int] NULL,
	[MonthName] [varchar](15) NULL,
	[MonthShort] [char](5) NULL,
	[Season] [varchar](15) NULL,
	[Week] [int] NULL,
	[Day] [int] NULL,
	[DayName] [varchar](15) NULL,
	[DayShort] [char](3) NULL,
	[MonthOfSemestre] [int] NULL,
	[MonthOfCuatrimestre] [int] NULL,
	[MonthOfTrimestre] [int] NULL,
	[MonthOfBimestre] [int] NULL,
	[IsWeekend] [bit] NULL,
	[IsWeekday] [bit] NULL,
	[WeekOfCuatrimestre] [int] NULL,
	[WeekOfTrimestre] [int] NULL,
	[WeekOfMonth] [int] NULL,
);

-- 2. Tabla de Agentes (Visitadores Médicos)
CREATE TABLE Dim_Agentes (
    ID NVARCHAR(20) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Territorio NVARCHAR(50),
    FechaIngreso NVARCHAR(8),
    Genero NVARCHAR(2)
);

-- 3. Tabla de Clientes (Farmacias, Hospitales, Distribuidores)
CREATE TABLE Dim_Clientes (
    ID INT PRIMARY KEY,
    Nombre NVARCHAR(150),
    Tipo NVARCHAR(50), -- Ej: Farmacia, Hospital, Público
    Region NVARCHAR(50)
);

-- 4. Tabla de Productos
CREATE TABLE Dim_Productos (
    ID NVARCHAR(20) PRIMARY KEY,
    Nombre NVARCHAR(100),
    FamiliaTerapeutica NVARCHAR(50), -- Tu "Ramo"
    Tipo NVARCHAR(50),        -- Patente o Genérico
    Presentacion NVARCHAR(50)
);

-- 5. Tabla de Hechos (Ventas)
CREATE TABLE Fact_Ventas (
    ID INT PRIMARY KEY,
    Folio NVARCHAR(25),
    DateKey VARCHAR(8),
    Agente NVARCHAR(20),
    Cliente INT,
    Producto NVARCHAR(20),
    Monto DECIMAL(18, 2),
    Unidades INT,
    Estatus NVARCHAR(20),         -- Nuevo o Renovado
    
    -- Relaciones (Foreign Keys)
    FOREIGN KEY (DateKey) REFERENCES Dim_Calendario(DateKey),
    FOREIGN KEY (Agente) REFERENCES Dim_Agentes(ID),
    FOREIGN KEY (Cliente) REFERENCES Dim_Clientes(ID),
    FOREIGN KEY (Producto) REFERENCES Dim_Productos(ID)
);



-- 6. Tabla de Metas (Para comparar vs. Ventas)
CREATE TABLE Fact_Metas (
    ID INT PRIMARY KEY IDENTITY(1,1),
    DateKey VARCHAR(8),
    Meta DECIMAL(18, 2),   -- Esto es el monto de la meta
    FOREIGN KEY (DateKey) REFERENCES Dim_Calendario(DateKey)
);