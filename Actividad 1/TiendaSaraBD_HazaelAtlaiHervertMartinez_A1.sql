USE [master]
GO
/****** Object:  Database [TiendaSara]    Script Date: 11/02/2025 09:26:56 p. m. ******/
CREATE DATABASE [TiendaSara]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'TiendaSara', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\TiendaSara.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'TiendaSara_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\TiendaSara_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [TiendaSara] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [TiendaSara].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [TiendaSara] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [TiendaSara] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [TiendaSara] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [TiendaSara] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [TiendaSara] SET ARITHABORT OFF 
GO
ALTER DATABASE [TiendaSara] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [TiendaSara] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [TiendaSara] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [TiendaSara] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [TiendaSara] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [TiendaSara] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [TiendaSara] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [TiendaSara] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [TiendaSara] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [TiendaSara] SET  DISABLE_BROKER 
GO
ALTER DATABASE [TiendaSara] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [TiendaSara] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [TiendaSara] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [TiendaSara] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [TiendaSara] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [TiendaSara] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [TiendaSara] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [TiendaSara] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [TiendaSara] SET  MULTI_USER 
GO
ALTER DATABASE [TiendaSara] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [TiendaSara] SET DB_CHAINING OFF 
GO
ALTER DATABASE [TiendaSara] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [TiendaSara] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [TiendaSara] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [TiendaSara] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [TiendaSara] SET QUERY_STORE = ON
GO
ALTER DATABASE [TiendaSara] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [TiendaSara]
GO
/****** Object:  Table [dbo].[Carrito]    Script Date: 11/02/2025 09:26:56 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Carrito](
	[IdCarrito] [int] NOT NULL,
	[FolioVenta] [varchar](50) NOT NULL,
	[TotalCompra] [decimal](10, 2) NULL,
	[Estatus] [varchar](50) NULL,
	[Fecha] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCarrito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CarritoDetalle]    Script Date: 11/02/2025 09:26:56 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CarritoDetalle](
	[IdCarritoD] [int] NOT NULL,
	[IdCarrito] [int] NULL,
	[IdProducto] [int] NULL,
	[Cantidad] [int] NOT NULL,
	[Subtotal] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCarritoD] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[categorias]    Script Date: 11/02/2025 09:26:56 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[categorias](
	[IdCategoria] [int] NOT NULL,
	[Descripcion] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCategoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[marcas]    Script Date: 11/02/2025 09:26:56 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[marcas](
	[IdMarca] [int] NOT NULL,
	[Descripcion] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMarca] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[productos]    Script Date: 11/02/2025 09:26:56 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[productos](
	[IdProductos] [int] NOT NULL,
	[Descripcion] [varchar](100) NOT NULL,
	[Precio] [decimal](10, 2) NOT NULL,
	[Cantidad] [int] NOT NULL,
	[IdCategorias] [int] NULL,
	[IdMarcas] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[IdProductos] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (1, N'Electrodomésticos')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (2, N'Tecnología')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (3, N'Hogar')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (4, N'Jardín')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (5, N'Deportes')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (6, N'Ropa')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (7, N'Calzado')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (8, N'Accesorios')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (9, N'Muebles')
GO
INSERT [dbo].[categorias] ([IdCategoria], [Descripcion]) VALUES (10, N'Tecnología de la Información')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (1, N'Mabe')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (2, N'Samsung')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (3, N'Sony')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (4, N'LG')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (5, N'Nike')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (6, N'Adidas')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (7, N'Apple')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (8, N'Dell')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (9, N'HP')
GO
INSERT [dbo].[marcas] ([IdMarca], [Descripcion]) VALUES (10, N'Lenovo')
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (1, N'Refrigerador', CAST(800.00 AS Decimal(10, 2)), 10, 1, 1)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (2, N'Televisor', CAST(500.00 AS Decimal(10, 2)), 5, 2, 2)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (3, N'Lavadora', CAST(600.00 AS Decimal(10, 2)), 8, 1, 1)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (4, N'Sofá', CAST(300.00 AS Decimal(10, 2)), 4, 9, 1)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (5, N'Laptop', CAST(1000.00 AS Decimal(10, 2)), 6, 10, 7)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (6, N'Cámara', CAST(400.00 AS Decimal(10, 2)), 3, 2, 3)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (7, N'Zapatillas', CAST(80.00 AS Decimal(10, 2)), 15, 6, 5)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (8, N'Camisa', CAST(30.00 AS Decimal(10, 2)), 20, 6, 6)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (9, N'Mesa', CAST(150.00 AS Decimal(10, 2)), 10, 9, 1)
GO
INSERT [dbo].[productos] ([IdProductos], [Descripcion], [Precio], [Cantidad], [IdCategorias], [IdMarcas]) VALUES (10, N'Teléfono', CAST(700.00 AS Decimal(10, 2)), 12, 2, 7)
GO
ALTER TABLE [dbo].[CarritoDetalle]  WITH CHECK ADD FOREIGN KEY([IdCarrito])
REFERENCES [dbo].[Carrito] ([IdCarrito])
GO
ALTER TABLE [dbo].[CarritoDetalle]  WITH CHECK ADD FOREIGN KEY([IdProducto])
REFERENCES [dbo].[productos] ([IdProductos])
GO
ALTER TABLE [dbo].[productos]  WITH CHECK ADD FOREIGN KEY([IdCategorias])
REFERENCES [dbo].[categorias] ([IdCategoria])
GO
ALTER TABLE [dbo].[productos]  WITH CHECK ADD FOREIGN KEY([IdMarcas])
REFERENCES [dbo].[marcas] ([IdMarca])
GO
USE [master]
GO
ALTER DATABASE [TiendaSara] SET  READ_WRITE 
GO
