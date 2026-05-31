USE [master]
GO
/****** Object:  Database [EcommerceDB]    Script Date: 10/10/2025 12:00:35 AM ******/
CREATE DATABASE [EcommerceDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'EcommerceDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\EcommerceDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'EcommerceDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\EcommerceDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [EcommerceDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [EcommerceDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [EcommerceDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [EcommerceDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [EcommerceDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [EcommerceDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [EcommerceDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [EcommerceDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [EcommerceDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [EcommerceDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [EcommerceDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [EcommerceDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [EcommerceDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [EcommerceDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [EcommerceDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [EcommerceDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [EcommerceDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [EcommerceDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [EcommerceDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [EcommerceDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [EcommerceDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [EcommerceDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [EcommerceDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [EcommerceDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [EcommerceDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [EcommerceDB] SET  MULTI_USER 
GO
ALTER DATABASE [EcommerceDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [EcommerceDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [EcommerceDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [EcommerceDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [EcommerceDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [EcommerceDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [EcommerceDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [EcommerceDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [EcommerceDB]
GO
/****** Object:  Table [dbo].[Categories]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[CategoryId] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[CategoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductId] [int] IDENTITY(1,1) NOT NULL,
	[CategoryId] [int] NOT NULL,
	[Name] [nvarchar](200) NOT NULL,
	[Description] [nvarchar](max) NULL,
	[Price] [decimal](18, 2) NOT NULL,
	[StockQuantity] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductImages]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductImages](
	[ImageId] [int] IDENTITY(1,1) NOT NULL,
	[ProductId] [int] NOT NULL,
	[ImageUrl] [nvarchar](500) NOT NULL,
	[IsPrimary] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ImageId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_ProductWithMainImage]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

        CREATE VIEW [dbo].[vw_ProductWithMainImage] AS
        SELECT 
            p.ProductId,
            p.Name,
            p.Description,
            p.Price,
            p.StockQuantity,
            c.CategoryName AS CategoryName,
            img.ImageUrl AS MainImageUrl,
            p.CreatedDate
        FROM dbo.Products p
        LEFT JOIN dbo.Categories c ON p.CategoryId = c.CategoryId
        LEFT JOIN dbo.ProductImages img ON p.ProductId = img.ProductId AND img.IsPrimary = 1;
GO
/****** Object:  Table [dbo].[AspNetRoles]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoles](
	[Id] [nvarchar](128) NOT NULL,
	[Name] [nvarchar](256) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserClaims]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](128) NOT NULL,
	[ClaimType] [nvarchar](max) NULL,
	[ClaimValue] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserLogins]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserLogins](
	[LoginProvider] [nvarchar](128) NOT NULL,
	[ProviderKey] [nvarchar](128) NOT NULL,
	[UserId] [nvarchar](128) NOT NULL,
 CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY CLUSTERED 
(
	[LoginProvider] ASC,
	[ProviderKey] ASC,
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserRoles]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserRoles](
	[UserId] [nvarchar](128) NOT NULL,
	[RoleId] [nvarchar](128) NOT NULL,
 CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUsers]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUsers](
	[Id] [nvarchar](128) NOT NULL,
	[UserName] [nvarchar](256) NOT NULL,
	[Email] [nvarchar](256) NULL,
	[EmailConfirmed] [bit] NOT NULL,
	[PasswordHash] [nvarchar](max) NULL,
	[SecurityStamp] [nvarchar](max) NULL,
	[PhoneNumber] [nvarchar](max) NULL,
	[PhoneNumberConfirmed] [bit] NOT NULL,
	[TwoFactorEnabled] [bit] NOT NULL,
	[LockoutEndDateUtc] [datetime] NULL,
	[LockoutEnabled] [bit] NOT NULL,
	[AccessFailedCount] [int] NOT NULL,
	[FirstName] [nvarchar](100) NULL,
	[LastName] [nvarchar](100) NULL,
	[DisplayName] [nvarchar](200) NULL,
	[IsActive] [bit] NOT NULL,
	[IsManagerApproved] [bit] NOT NULL,
	[ManagerApprovedBy] [nvarchar](128) NULL,
	[ManagerApprovedDate] [datetime] NULL,
	[IsApproved] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CartItems]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CartItems](
	[CartItemId] [int] IDENTITY(1,1) NOT NULL,
	[CartId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CartItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Carts]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Carts](
	[CartId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](128) NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CartId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderItems]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderItems](
	[OrderItemId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[Price] [decimal](18, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[OrderId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](128) NOT NULL,
	[OrderDate] [datetime] NOT NULL,
	[TotalAmount] [decimal](18, 2) NOT NULL,
	[Status] [nvarchar](50) NOT NULL,
	[ShippingAddress] [nvarchar](500) NULL,
	[CustomerName] [nvarchar](200) NULL,
	[PhoneNumber] [nvarchar](20) NULL,
	[DeliveryOption] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderStatusHistory]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderStatusHistory](
	[HistoryId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[Status] [nvarchar](50) NOT NULL,
	[ChangedBy] [nvarchar](128) NULL,
	[ChangedDate] [datetime] NOT NULL,
	[Note] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[HistoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Payments]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Payments](
	[PaymentId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[PaymentMethod] [nvarchar](50) NOT NULL,
	[TransactionId] [nvarchar](200) NULL,
	[Amount] [decimal](18, 2) NOT NULL,
	[PaymentStatus] [nvarchar](50) NOT NULL,
	[PaymentDate] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[PaymentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RoleRequests]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RoleRequests](
	[RequestId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](128) NOT NULL,
	[RequestedRole] [nvarchar](50) NOT NULL,
	[IsApproved] [bit] NOT NULL,
	[RequestDate] [datetime] NOT NULL,
	[RequestedRoleId] [nvarchar](128) NULL,
	[RequestStatus] [nvarchar](20) NOT NULL,
	[ApprovedByUserId] [nvarchar](128) NULL,
	[ApprovedDate] [datetime] NULL,
	[RejectionReason] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[RequestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name]) VALUES (N'53E1654B-CB49-4B77-B547-4329FE6A4E49', N'Admin')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name]) VALUES (N'3C65464C-37FE-4D36-B35E-F0763BB907B7', N'Customer')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name]) VALUES (N'72B2A349-D6ED-4C88-B4BD-04BD30CC6E1D', N'Manager')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name]) VALUES (N'AB545BBD-0F1D-495C-B027-8E7333F823F8', N'Owner')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'13f80b93-bc19-4156-93fc-853fcb47b21e', N'72B2A349-D6ED-4C88-B4BD-04BD30CC6E1D')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', N'53E1654B-CB49-4B77-B547-4329FE6A4E49')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', N'AB545BBD-0F1D-495C-B027-8E7333F823F8')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'473136ef-8f46-4ad4-afc5-172875877f95', N'3C65464C-37FE-4D36-B35E-F0763BB907B7')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'59b87913-e222-483a-9648-ed017f80a5db', N'72B2A349-D6ED-4C88-B4BD-04BD30CC6E1D')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'6c8f6783-3276-42ba-9555-dd9fd3b3cd08', N'72B2A349-D6ED-4C88-B4BD-04BD30CC6E1D')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'80839491-e23f-4c82-ac75-d05074c3c604', N'72B2A349-D6ED-4C88-B4BD-04BD30CC6E1D')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'84fe90c5-7dfe-4ebe-bdfa-d59eea439c55', N'3C65464C-37FE-4D36-B35E-F0763BB907B7')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', N'3C65464C-37FE-4D36-B35E-F0763BB907B7')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'fb3097ba-c4cf-4bf7-8067-502d244fa8dd', N'3C65464C-37FE-4D36-B35E-F0763BB907B7')
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'13f80b93-bc19-4156-93fc-853fcb47b21e', N'Nadeem@gmail.com', N'Nadeem@gmail.com', 0, N'ANwsJ6iQv3Y30fxMe6hjKG18XnovWh0Pl89igd0Wh2qscheLI1xiOOGffrt9XhCW/g==', N'd4a5df99-a8d6-492d-b026-4aab8d669fb2', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'1ee3309d-1730-4173-9b9d-1295e9048269', N'Ahmad@gmail.com', N'Ahmad@gmail.com', 0, N'AIIIqa92y6BP2CXP+Rs2dKQTvW7V2C0FFJf+/6gkpIif5dqgkGW4tCX55QcSHOpRpw==', N'1ff68330-4e81-45a1-8b02-75d0cd6a7088', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', N'admin@site.com', N'admin@site.com', 1, N'AOQMG1BFNFUM4+0pTa84IOf68bf3JDlT1K/36eLz+i52Ra6E4vSYNMVEO1RelTllfw==', N'936f1a28-6c01-4fc1-9fbc-8c739c11e3fc', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'3afb2e0d-85cc-4232-b82d-0fd4b7e8ba52', N'ahsan@gmail.com', N'ahsan@gmail.com', 0, N'ADdb8hbjXKq1Kp7L1LzqwhDLaF1d8Zufy8lkm0LxnlzKT5fbveleDb1gplvkZrUpgQ==', N'17a1736b-2f88-4dbe-ac97-e140d9e4cc36', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'473136ef-8f46-4ad4-afc5-172875877f95', N'mohsin@gmail.com', N'mohsin@gmail.com', 0, N'AOdK4jboYdyEWLX+rcTACC6P9aYk/TeI2SyTNSaPF1zg9Jn34rqAwjr17hDRmrMYxg==', N'baed40b4-afd6-45bf-9dc3-47f51391ff92', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'59b87913-e222-483a-9648-ed017f80a5db', N'Qayyum@gmail.com', N'Qayyum@gmail.com', 0, N'ANhKN6tRuUUeGg59t6o19vSCe3Q5LUOvyWpUS4OuPegenp1n+mxAhI9ODuTUuBMajw==', N'd93887c4-adc0-4b1c-83f7-984fb3524839', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'6c8f6783-3276-42ba-9555-dd9fd3b3cd08', N'Munir@gmail.com', N'Munir@gmail.com', 0, N'ALNH9777yNrPVB8GLMaXHEcfPQyJnf3aCqMlR2SaApV4kSwhEWJlX3z2BCsJshRrAA==', N'6f5a9dda-4d48-497d-8050-41d6ce58a9a6', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'80839491-e23f-4c82-ac75-d05074c3c604', N'Rafia@gmail.com', N'Rafia@gmail.com', 0, N'AL6H1W2ubRZZYsB5dneiSopzVGgA9IDUCEpcWpL+7+SOzCWzpGVN8yYNykbSZ1q1wQ==', N'521618f6-1ab1-46ac-a463-b7fdf4df097d', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'84fe90c5-7dfe-4ebe-bdfa-d59eea439c55', N'Ali@gmail.com', N'Ali@gmail.com', 0, N'AOEXCF1BWn6Q8AVUniVuqsG/0TSqUkhs2Cp1YBSmKg16RWvexpCp8y0E7oQsSFaa6A==', N'80797418-75ea-4144-a7ac-68892633bb51', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'8bb17606-37fe-472c-ae06-ca5dacd2120c', N'Saleem@gmail.com', N'Saleem@gmail.com', 0, N'AH3pqh6ou3ym3C1lnZq/YmRYaKo/bRiEnJ/Mnw7ncWLIldzCNZWPOD7J2ntqmoixLw==', N'0774216a-0ab4-43c4-ad6c-1158699e3dd1', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', N'Naghma@gmail.com', N'Naghma@gmail.com', 0, N'AKC6lIrDhgTJzWe9Jdf4LJ5ocf2TjwTb0g7403SlhlbVdqcfalLnJbsN9xqiFWhOAQ==', N'73fd53e7-25e4-4b2e-b343-13101a1d7805', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [Email], [EmailConfirmed], [PasswordHash], [SecurityStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEndDateUtc], [LockoutEnabled], [AccessFailedCount], [FirstName], [LastName], [DisplayName], [IsActive], [IsManagerApproved], [ManagerApprovedBy], [ManagerApprovedDate], [IsApproved]) VALUES (N'fb3097ba-c4cf-4bf7-8067-502d244fa8dd', N'Arif@gmail.com', N'Arif@gmail.com', 0, N'AERdFxWX6ZarFsTid8lBVB+S8mYokQ7wlKxTL2wrL26VCRNO6l7waFRQ8khGBiuMOQ==', N'868d1849-0597-4987-9171-461b6de0c1ba', NULL, 0, 0, NULL, 1, 0, NULL, NULL, NULL, 1, 0, NULL, NULL, 0)
GO
SET IDENTITY_INSERT [dbo].[CartItems] ON 
GO
INSERT [dbo].[CartItems] ([CartItemId], [CartId], [ProductId], [Quantity]) VALUES (1, 2, 1, 2)
GO
INSERT [dbo].[CartItems] ([CartItemId], [CartId], [ProductId], [Quantity]) VALUES (2, 2, 2, 1)
GO
SET IDENTITY_INSERT [dbo].[CartItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Carts] ON 
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (1, N'1ee3309d-1730-4173-9b9d-1295e9048269', CAST(N'2025-10-04T20:20:47.327' AS DateTime), 1)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (2, N'84fe90c5-7dfe-4ebe-bdfa-d59eea439c55', CAST(N'2025-10-04T20:57:46.807' AS DateTime), 1)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (3, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-04T22:47:38.717' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (4, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T19:00:06.857' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (5, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:20:56.227' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (6, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:22:29.573' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (7, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:53:29.843' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (8, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:55:40.007' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (9, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:00:32.107' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (10, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:04:28.383' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (11, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:08:28.977' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (12, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:09:06.550' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (13, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-06T10:42:39.973' AS DateTime), 1)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (14, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T12:32:25.177' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (15, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T13:32:15.143' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (16, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T18:25:46.010' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (17, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T19:27:34.380' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (18, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T20:36:45.027' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (19, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:10:48.283' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (20, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:24:28.717' AS DateTime), 0)
GO
INSERT [dbo].[Carts] ([CartId], [UserId], [CreatedDate], [IsActive]) VALUES (21, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:34:31.297' AS DateTime), 0)
GO
SET IDENTITY_INSERT [dbo].[Carts] OFF
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description]) VALUES (1, N'Shoes', N'Joggers')
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description]) VALUES (2, N'Trimmers', N'Latest Styles & Sound Proof')
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description]) VALUES (3, N'Scissors', N'J2 Steel')
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItems] ON 
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (1, 1, 1, 1, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (2, 1, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (3, 2, 2, 3, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (4, 2, 1, 1, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (5, 3, 2, 5, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (6, 3, 1, 2, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (7, 4, 2, 4, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (8, 4, 1, 6, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (9, 5, 1, 6, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (10, 6, 1, 1, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (11, 7, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (12, 8, 1, 2, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (13, 9, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (14, 10, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (15, 11, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (16, 12, 1, 1, CAST(2500.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (17, 13, 3, 1, CAST(6200.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (18, 13, 2, 3, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (19, 14, 3, 2, CAST(6200.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (20, 14, 2, 1, CAST(1800.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (21, 15, 2, 2, CAST(1950.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (22, 15, 6, 3, CAST(2100.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (23, 15, 3, 4, CAST(6200.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (24, 16, 2, 2, CAST(1950.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (25, 16, 6, 3, CAST(2100.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (26, 17, 3, 2, CAST(6200.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (27, 17, 6, 1, CAST(2100.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (28, 18, 3, 4, CAST(6200.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (29, 18, 10, 1, CAST(2600.00 AS Decimal(18, 2)))
GO
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (1, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-04T22:48:39.000' AS DateTime), CAST(4300.00 AS Decimal(18, 2)), N'Delivered', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (2, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:12:25.000' AS DateTime), CAST(8463.20 AS Decimal(18, 2)), N'Delivered', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (3, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:21:49.000' AS DateTime), CAST(15880.00 AS Decimal(18, 2)), N'Delivered', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (4, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:51:17.887' AS DateTime), CAST(22200.00 AS Decimal(18, 2)), N'Placed', N'KHI', N'Naghma Javed', N'08786', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (5, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:53:46.380' AS DateTime), CAST(15000.00 AS Decimal(18, 2)), N'Placed', N'KHI', N'Naghma Javed', N'989', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (6, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T20:56:22.657' AS DateTime), CAST(2500.00 AS Decimal(18, 2)), N'Placed', N'KHI', N'Naghma Javed', N'9897', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (7, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:01:18.690' AS DateTime), CAST(1800.00 AS Decimal(18, 2)), N'Placed', N'KHI', N'Naghma', N'0388888888', N'Express')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (8, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:06:18.697' AS DateTime), CAST(5000.00 AS Decimal(18, 2)), N'Placed', N'SKT', N'Naghma Javed', N'032627327362837', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (9, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:08:46.193' AS DateTime), CAST(1800.00 AS Decimal(18, 2)), N'Placed', N'k', N'jhj', N'97709765646', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (10, N'9ff2828d-2952-48d3-985f-cf60d4a9a00e', CAST(N'2025-10-05T21:26:10.440' AS DateTime), CAST(1800.00 AS Decimal(18, 2)), N'Placed', N'KHi', N'Naghma Javed', N'098', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (11, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T12:34:58.233' AS DateTime), CAST(1800.00 AS Decimal(18, 2)), N'Placed', N'Hilal e Ahmer colony Gujranwala', N'Mohsin Saleem', N'03136486650', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (12, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T13:32:33.873' AS DateTime), CAST(2500.00 AS Decimal(18, 2)), N'Placed', N'Hilal e Ahmer colony Gujranwala', N'Mohsin Saleem', N'03136486650', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (13, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T18:26:32.257' AS DateTime), CAST(11600.00 AS Decimal(18, 2)), N'Placed', N'House no 154,block C,HilaleAhmer colony Gujranwala', N'Muhammad Mohsin Saleem', N'03136486650', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (14, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T20:07:34.757' AS DateTime), CAST(14200.00 AS Decimal(18, 2)), N'Placed', N'House no 154,block C,HilaleAhmer colony Gujranwala', N'Muhammad Mohsin Saleem', N'03136486650', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (15, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-06T21:05:00.000' AS DateTime), CAST(35000.00 AS Decimal(18, 2)), N'Delivered', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (16, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:19:34.000' AS DateTime), CAST(10200.00 AS Decimal(18, 2)), N'Delivered', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (17, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:25:11.437' AS DateTime), CAST(14500.00 AS Decimal(18, 2)), N'Placed', N'House no 154,block C,HilaleAhmer colony Gujranwala', N'Muhammad Mohsin Saleem', N'03136486650', N'Standard')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status], [ShippingAddress], [CustomerName], [PhoneNumber], [DeliveryOption]) VALUES (18, N'473136ef-8f46-4ad4-afc5-172875877f95', CAST(N'2025-10-07T04:34:56.780' AS DateTime), CAST(27400.00 AS Decimal(18, 2)), N'Placed', N'House no 154,block C,HilaleAhmer colony Gujranwala', N'Muhammad Mohsin Saleem', N'03136486650', N'Standard')
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Payments] ON 
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (1, 1, N'COD', N'72e6b966-ffb4-4790-8e7a-fe8ed1c3ac6c', CAST(4300.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-04T22:48:40.133' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (2, 2, N'COD', N'7dc13271-e57a-441d-a6ac-4bd292d66fde', CAST(8463.20 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T20:12:25.700' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (3, 3, N'COD', N'c6e33d83-eb4a-4dce-84f8-a0cbb0f29a3e', CAST(15880.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T20:21:49.490' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (4, 4, N'COD', N'ddc48790-3882-4284-b3e8-8f06036d9058', CAST(22200.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T20:51:17.953' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (5, 5, N'COD', N'b48aa567-a8da-415f-adcd-95ce26636670', CAST(15000.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T20:53:46.413' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (6, 6, N'COD', N'5fa4b137-897d-494d-813c-01ddc70c2fa2', CAST(2500.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T20:56:22.683' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (7, 7, N'Card', N'6e32f83d-1770-4137-b991-0a305ce3f955', CAST(1800.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T21:01:18.707' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (8, 8, N'Card', N'd8359a98-de79-4e65-9752-3bfbe4cedce7', CAST(5000.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T21:06:18.760' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (9, 9, N'Card', N'04329a5e-b670-4e42-95d7-d7c4aedde772', CAST(1800.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T21:08:46.223' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (10, 10, N'Card', N'1a7d6b5c-a109-413a-8515-b8119f03dfb6', CAST(1800.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-05T21:26:10.467' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (11, 11, N'COD', N'a2402fd2-21dd-4eda-a80a-b539174c6630', CAST(1800.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-06T12:34:58.280' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (12, 12, N'Card', N'd2976d44-e440-4ac8-a77c-7c7a6029796a', CAST(2500.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-06T13:32:33.923' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (13, 13, N'Card', N'd1c48925-78e9-4512-8989-6371fa69ce55', CAST(11600.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-06T18:26:32.337' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (14, 14, N'COD', N'8ccee0c1-ac1f-443a-9a3f-3ffac1a604a3', CAST(14200.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-06T20:07:34.790' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (15, 15, N'Bank', N'cbe15205-1103-4581-8820-0ce9f9bb7766', CAST(35000.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-06T21:05:00.210' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (16, 16, N'COD', N'9c71bcdd-9321-439b-bc65-029371fa1920', CAST(10200.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-07T04:19:34.113' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (17, 17, N'COD', N'd38513d2-10db-493b-be6f-9f79cd2cb05f', CAST(14500.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-07T04:25:11.437' AS DateTime))
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentMethod], [TransactionId], [Amount], [PaymentStatus], [PaymentDate]) VALUES (18, 18, N'COD', N'eb1c1444-c96d-42b1-a194-805687350c39', CAST(27400.00 AS Decimal(18, 2)), N'Completed', CAST(N'2025-10-07T04:34:56.807' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Payments] OFF
GO
SET IDENTITY_INSERT [dbo].[ProductImages] ON 
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (1, 3, N'/Content/Images/Uploads/e89dc43e-c059-4969-8286-76190df80ca1.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (2, 2, N'/Content/Images/Uploads/4c32e7f6-2426-4bd9-b625-e1d8ca3509a8.jpeg', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (3, 1, N'/Content/Images/Uploads/11caa778-f52e-4b03-9d07-0609dc551d89.png', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (4, 1, N'/Content/Images/Uploads/b526af09-b707-42e3-b2b5-4e938dfd970d.webp', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (5, 1, N'/Content/Images/Uploads/a9a4c3e1-42b3-419a-8a19-d3ae6359a256.webp', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (6, 1, N'/Content/Images/Uploads/4f2aead8-8850-4846-a5b8-bc51e64f2b49.webp', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (7, 1, N'/Content/Images/Uploads/6b9e50f0-c589-4edb-801d-61411ba47512.jpg', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (8, 1, N'/Content/Images/Uploads/991405f9-c579-4350-8a49-da1827e7f85b.jpg', 0)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (19, 6, N'/Content/Images/Uploads/6480618c-7c86-43b9-b1d5-c0389e8dab5f.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (20, 7, N'/Content/Images/Uploads/ecf3ec47-7742-48cf-b4db-4fbfb2811a10.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (21, 8, N'/Content/Images/Uploads/dfd170c5-3947-42d5-b6ab-f1f86835c8d1.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (22, 9, N'/Content/Images/Uploads/92eb175a-4bbc-4bc4-a1b0-26484c3a15db.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (24, 10, N'~/Content/Images/Uploads/935f0f9a-feea-4005-ba40-0925e086eec7.jpg', 1)
GO
INSERT [dbo].[ProductImages] ([ImageId], [ProductId], [ImageUrl], [IsPrimary]) VALUES (26, 1, N'~/Content/Images/Uploads/78acb562-4c3d-4d7c-a44f-f706a961f736.jpeg', 1)
GO
SET IDENTITY_INSERT [dbo].[ProductImages] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (1, 1, N'Jogger', N'Double sole', CAST(2550.00 AS Decimal(18, 2)), 65, CAST(N'2025-03-10T00:00:00.000' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (2, 1, N'Sandle', N'With Heels', CAST(1950.00 AS Decimal(18, 2)), 92, CAST(N'2025-02-10T00:00:00.000' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (3, 2, N'VGR V-290 Hair Cutting Trimmer', N'Best for Salons', CAST(6200.00 AS Decimal(18, 2)), 137, CAST(N'2025-10-06T14:03:25.470' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (6, 2, N'VGR Yellow Trimmer', N'for zero gap cutting', CAST(2100.00 AS Decimal(18, 2)), 17, CAST(N'2025-10-06T20:23:23.710' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (7, 2, N'Buddha Trimmer', N'Zero Gap Machine', CAST(2000.00 AS Decimal(18, 2)), 44, CAST(N'2025-10-06T20:39:54.947' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (8, 3, N'New Style Scissors', N'Export Quality', CAST(1200.00 AS Decimal(18, 2)), 120, CAST(N'2025-10-06T20:48:43.610' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (9, 3, N'Black Scissors', N'Export Quality', CAST(1300.00 AS Decimal(18, 2)), 12, CAST(N'2025-10-06T20:54:27.247' AS DateTime), 1)
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [Name], [Description], [Price], [StockQuantity], [CreatedDate], [IsActive]) VALUES (10, 2, N'Enchen Hair Cutting Machine', N'for Hair Cut', CAST(2600.00 AS Decimal(18, 2)), 29, CAST(N'2025-10-07T02:14:34.590' AS DateTime), 1)
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[RoleRequests] ON 
GO
INSERT [dbo].[RoleRequests] ([RequestId], [UserId], [RequestedRole], [IsApproved], [RequestDate], [RequestedRoleId], [RequestStatus], [ApprovedByUserId], [ApprovedDate], [RejectionReason]) VALUES (1, N'13f80b93-bc19-4156-93fc-853fcb47b21e', N'Manager', 0, CAST(N'2025-10-04T22:49:30.180' AS DateTime), NULL, N'Approved', N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', CAST(N'2025-10-06T13:21:31.483' AS DateTime), NULL)
GO
INSERT [dbo].[RoleRequests] ([RequestId], [UserId], [RequestedRole], [IsApproved], [RequestDate], [RequestedRoleId], [RequestStatus], [ApprovedByUserId], [ApprovedDate], [RejectionReason]) VALUES (2, N'8bb17606-37fe-472c-ae06-ca5dacd2120c', N'Manager', 0, CAST(N'2025-10-06T13:23:45.527' AS DateTime), NULL, N'Rejected', N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', CAST(N'2025-10-06T13:25:11.323' AS DateTime), N'Dont Know')
GO
INSERT [dbo].[RoleRequests] ([RequestId], [UserId], [RequestedRole], [IsApproved], [RequestDate], [RequestedRoleId], [RequestStatus], [ApprovedByUserId], [ApprovedDate], [RejectionReason]) VALUES (3, N'6c8f6783-3276-42ba-9555-dd9fd3b3cd08', N'Manager', 0, CAST(N'2025-10-06T13:35:15.410' AS DateTime), NULL, N'Approved', N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', CAST(N'2025-10-06T13:35:57.127' AS DateTime), NULL)
GO
INSERT [dbo].[RoleRequests] ([RequestId], [UserId], [RequestedRole], [IsApproved], [RequestDate], [RequestedRoleId], [RequestStatus], [ApprovedByUserId], [ApprovedDate], [RejectionReason]) VALUES (4, N'59b87913-e222-483a-9648-ed017f80a5db', N'Manager', 0, CAST(N'2025-10-06T19:42:05.217' AS DateTime), NULL, N'Approved', N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', CAST(N'2025-10-06T19:52:50.617' AS DateTime), NULL)
GO
INSERT [dbo].[RoleRequests] ([RequestId], [UserId], [RequestedRole], [IsApproved], [RequestDate], [RequestedRoleId], [RequestStatus], [ApprovedByUserId], [ApprovedDate], [RejectionReason]) VALUES (5, N'80839491-e23f-4c82-ac75-d05074c3c604', N'Manager', 0, CAST(N'2025-10-07T04:34:09.927' AS DateTime), NULL, N'Approved', N'2ED2E6BA-21D4-4CCC-97A3-042360C188E5', CAST(N'2025-10-07T04:39:15.440' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[RoleRequests] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_AspNetRoles_Name]    Script Date: 10/10/2025 12:00:36 AM ******/
CREATE UNIQUE NONCLUSTERED INDEX [IX_AspNetRoles_Name] ON [dbo].[AspNetRoles]
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_AspNetUsers_UserName]    Script Date: 10/10/2025 12:00:36 AM ******/
CREATE UNIQUE NONCLUSTERED INDEX [IX_AspNetUsers_UserName] ON [dbo].[AspNetUsers]
(
	[UserName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((0)) FOR [EmailConfirmed]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((0)) FOR [PhoneNumberConfirmed]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((0)) FOR [TwoFactorEnabled]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((1)) FOR [LockoutEnabled]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((0)) FOR [AccessFailedCount]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  CONSTRAINT [DF_AspNetUsers_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  CONSTRAINT [DF_AspNetUsers_IsManagerApproved]  DEFAULT ((0)) FOR [IsManagerApproved]
GO
ALTER TABLE [dbo].[AspNetUsers] ADD  DEFAULT ((0)) FOR [IsApproved]
GO
ALTER TABLE [dbo].[CartItems] ADD  DEFAULT ((1)) FOR [Quantity]
GO
ALTER TABLE [dbo].[Carts] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Carts] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT (getdate()) FOR [OrderDate]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT ('Pending') FOR [Status]
GO
ALTER TABLE [dbo].[OrderStatusHistory] ADD  DEFAULT (getdate()) FOR [ChangedDate]
GO
ALTER TABLE [dbo].[Payments] ADD  DEFAULT ('Pending') FOR [PaymentStatus]
GO
ALTER TABLE [dbo].[Payments] ADD  DEFAULT (getdate()) FOR [PaymentDate]
GO
ALTER TABLE [dbo].[ProductImages] ADD  DEFAULT ((0)) FOR [IsPrimary]
GO
ALTER TABLE [dbo].[Products] ADD  DEFAULT ((0)) FOR [StockQuantity]
GO
ALTER TABLE [dbo].[Products] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Products] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[RoleRequests] ADD  DEFAULT ((0)) FOR [IsApproved]
GO
ALTER TABLE [dbo].[RoleRequests] ADD  DEFAULT (getdate()) FOR [RequestDate]
GO
ALTER TABLE [dbo].[RoleRequests] ADD  DEFAULT ('Pending') FOR [RequestStatus]
GO
ALTER TABLE [dbo].[AspNetUserClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserClaims_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserClaims] CHECK CONSTRAINT [FK_AspNetUserClaims_Users]
GO
ALTER TABLE [dbo].[AspNetUserLogins]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserLogins_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserLogins] CHECK CONSTRAINT [FK_AspNetUserLogins_Users]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_Roles] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_Roles]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_Users]
GO
ALTER TABLE [dbo].[CartItems]  WITH CHECK ADD  CONSTRAINT [FK_CartItems_Carts] FOREIGN KEY([CartId])
REFERENCES [dbo].[Carts] ([CartId])
GO
ALTER TABLE [dbo].[CartItems] CHECK CONSTRAINT [FK_CartItems_Carts]
GO
ALTER TABLE [dbo].[CartItems]  WITH CHECK ADD  CONSTRAINT [FK_CartItems_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[CartItems] CHECK CONSTRAINT [FK_CartItems_Products]
GO
ALTER TABLE [dbo].[Carts]  WITH CHECK ADD  CONSTRAINT [FK_Carts_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[Carts] CHECK CONSTRAINT [FK_Carts_Users]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY([OrderId])
REFERENCES [dbo].[Orders] ([OrderId])
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Orders]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Products]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_Users]
GO
ALTER TABLE [dbo].[OrderStatusHistory]  WITH CHECK ADD  CONSTRAINT [FK_OrderStatusHistory_Orders] FOREIGN KEY([OrderId])
REFERENCES [dbo].[Orders] ([OrderId])
GO
ALTER TABLE [dbo].[OrderStatusHistory] CHECK CONSTRAINT [FK_OrderStatusHistory_Orders]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [FK_Payments_Orders] FOREIGN KEY([OrderId])
REFERENCES [dbo].[Orders] ([OrderId])
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [FK_Payments_Orders]
GO
ALTER TABLE [dbo].[ProductImages]  WITH CHECK ADD  CONSTRAINT [FK_ProductImages_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[ProductImages] CHECK CONSTRAINT [FK_ProductImages_Products]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([CategoryId])
REFERENCES [dbo].[Categories] ([CategoryId])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO
ALTER TABLE [dbo].[RoleRequests]  WITH NOCHECK ADD  CONSTRAINT [FK_RoleRequests_Roles] FOREIGN KEY([RequestedRoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
GO
ALTER TABLE [dbo].[RoleRequests] CHECK CONSTRAINT [FK_RoleRequests_Roles]
GO
ALTER TABLE [dbo].[RoleRequests]  WITH CHECK ADD  CONSTRAINT [FK_RoleRequests_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[RoleRequests] CHECK CONSTRAINT [FK_RoleRequests_Users]
GO
/****** Object:  StoredProcedure [dbo].[usp_ApproveRoleRequest]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_ApproveRoleRequest]
    @RequestId INT,
    @ApprovedBy NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @UserId NVARCHAR(128), @RequestedRoleId NVARCHAR(128);
    SELECT @UserId = UserId, @RequestedRoleId = RequestedRoleId
    FROM dbo.RoleRequests WHERE RequestId = @RequestId;

    IF @UserId IS NULL OR @RequestedRoleId IS NULL
    BEGIN
        RAISERROR('Request not found or missing role id',16,1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS(SELECT 1 FROM dbo.AspNetUserRoles WHERE UserId=@UserId AND RoleId=@RequestedRoleId)
            INSERT INTO dbo.AspNetUserRoles(UserId,RoleId) VALUES(@UserId,@RequestedRoleId);

        UPDATE dbo.RoleRequests
        SET IsApproved = 1,
            RequestStatus = 'Approved',
            ApprovedByUserId = @ApprovedBy,
            ApprovedDate = GETDATE()
        WHERE RequestId=@RequestId;

        DECLARE @rname NVARCHAR(50);
        SELECT @rname = Name FROM dbo.AspNetRoles WHERE Id=@RequestedRoleId;
        IF @rname='Manager'
            UPDATE dbo.AspNetUsers SET IsManagerApproved=1,ManagerApprovedBy=@ApprovedBy,ManagerApprovedDate=GETDATE()
            WHERE Id=@UserId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        RAISERROR('Error in ApproveRoleRequest',16,1);
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_RejectRoleRequest]    Script Date: 10/10/2025 12:00:36 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_RejectRoleRequest]
    @RequestId INT,
    @RejectedBy NVARCHAR(128),
    @Reason NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.RoleRequests
    SET IsApproved = 0,
        RequestStatus = 'Rejected',
        ApprovedByUserId = @RejectedBy,
        ApprovedDate = GETDATE(),
        RejectionReason = @Reason
    WHERE RequestId = @RequestId;
END
GO
USE [master]
GO
ALTER DATABASE [EcommerceDB] SET  READ_WRITE 
GO
