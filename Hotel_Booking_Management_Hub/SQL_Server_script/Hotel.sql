USE [hotelhub]
GO
/****** Object:  Table [dbo].[Booking_Services]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Booking_Services](
	[BookingServiceId] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[ServiceID] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[Subtotal] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Booking_Services] PRIMARY KEY CLUSTERED 
(
	[BookingServiceId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Bookings]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Bookings](
	[BookingID] [int] IDENTITY(1,1) NOT NULL,
	[GuestID] [int] NOT NULL,
	[RoomNumber] [int] NOT NULL,
	[StaffID] [int] NULL,
	[CheckInDate] [date] NOT NULL,
	[CheckOutDate] [date] NOT NULL,
	[BookingStatus] [varchar](50) NOT NULL,
	[TotalAmount] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Bookings] PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Guests]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Guests](
	[GuestID] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [varchar](50) NOT NULL,
	[LastName] [varchar](50) NOT NULL,
	[Email] [varchar](100) NOT NULL,
	[Phone] [varchar](20) NOT NULL,
	[CNIC_Passport] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Guests] PRIMARY KEY CLUSTERED 
(
	[GuestID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Hotel]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Hotel](
	[HotelID] [int] IDENTITY(1,1) NOT NULL,
	[HotelName] [varchar](100) NOT NULL,
	[Address] [varchar](250) NOT NULL,
	[City] [varchar](50) NOT NULL,
	[Phone] [varchar](25) NULL,
	[Email] [varchar](100) NULL,
	[StarRating] [decimal](2, 1) NULL,
 CONSTRAINT [PK_Hotel] PRIMARY KEY CLUSTERED 
(
	[HotelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Maintenance]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Maintenance](
	[MaintenanceID] [int] IDENTITY(1,1) NOT NULL,
	[RoomNumber] [int] NOT NULL,
	[StaffID] [int] NULL,
	[IssueDescription] [varchar](255) NOT NULL,
	[StartDate] [date] NOT NULL,
	[EndDate] [date] NULL,
	[Status] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Maintenance] PRIMARY KEY CLUSTERED 
(
	[MaintenanceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Payments]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Payments](
	[PaymentID] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[PaymentDate] [date] NOT NULL,
	[AmountPaid] [decimal](10, 2) NOT NULL,
	[PaymentMethod] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Payments] PRIMARY KEY CLUSTERED 
(
	[PaymentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Room_Types]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Room_Types](
	[TypeID] [int] IDENTITY(1,1) NOT NULL,
	[TypeName] [varchar](50) NOT NULL,
	[BasePrice] [decimal](10, 2) NOT NULL,
	[Capacity] [int] NOT NULL,
	[Description] [varchar](255) NULL,
 CONSTRAINT [PK_Room_Types] PRIMARY KEY CLUSTERED 
(
	[TypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Rooms]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Rooms](
	[RoomNumber] [int] NOT NULL,
	[HotelID] [int] NOT NULL,
	[TypeID] [int] NOT NULL,
	[FloorNumber] [int] NOT NULL,
	[Status] [varchar](20) NOT NULL,
 CONSTRAINT [PK_Rooms] PRIMARY KEY CLUSTERED 
(
	[RoomNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Services]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Services](
	[ServiceID] [int] IDENTITY(1,1) NOT NULL,
	[ServiceName] [varchar](50) NOT NULL,
	[Cost] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Services] PRIMARY KEY CLUSTERED 
(
	[ServiceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Staff]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Staff](
	[StaffID] [int] IDENTITY(1,1) NOT NULL,
	[HotelID] [int] NOT NULL,
	[FirstName] [varchar](50) NOT NULL,
	[LastName] [varchar](50) NOT NULL,
	[Role] [varchar](50) NOT NULL,
	[Email] [varchar](50) NULL,
	[Username] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Staff] PRIMARY KEY CLUSTERED 
(
	[StaffID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_amenities_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_amenities_inspection](
	[hotelId] [nvarchar](50) NOT NULL,
	[category] [nvarchar](50) NOT NULL,
	[amenity] [nvarchar](100) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_booking]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_booking](
	[hotel] [nvarchar](max) NULL,
	[is_canceled] [nvarchar](max) NULL,
	[lead_time] [nvarchar](max) NULL,
	[arrival_date_year] [nvarchar](max) NULL,
	[arrival_date_month] [nvarchar](max) NULL,
	[arrival_date_week_number] [nvarchar](max) NULL,
	[arrival_date_day_of_month] [nvarchar](max) NULL,
	[stays_in_weekend_nights] [nvarchar](max) NULL,
	[stays_in_week_nights] [nvarchar](max) NULL,
	[adults] [nvarchar](max) NULL,
	[children] [nvarchar](max) NULL,
	[babies] [nvarchar](max) NULL,
	[meal] [nvarchar](max) NULL,
	[country] [nvarchar](max) NULL,
	[market_segment] [nvarchar](max) NULL,
	[distribution_channel] [nvarchar](max) NULL,
	[is_repeated_guest] [nvarchar](max) NULL,
	[previous_cancellations] [nvarchar](max) NULL,
	[previous_bookings_not_canceled] [nvarchar](max) NULL,
	[reserved_room_type] [nvarchar](max) NULL,
	[assigned_room_type] [nvarchar](max) NULL,
	[booking_changes] [nvarchar](max) NULL,
	[deposit_type] [nvarchar](max) NULL,
	[agent] [nvarchar](max) NULL,
	[company] [nvarchar](max) NULL,
	[days_in_waiting_list] [nvarchar](max) NULL,
	[customer_type] [nvarchar](max) NULL,
	[adr] [nvarchar](max) NULL,
	[required_car_parking_spaces] [nvarchar](max) NULL,
	[total_of_special_requests] [nvarchar](max) NULL,
	[reservation_status] [nvarchar](max) NULL,
	[reservation_status_date] [nvarchar](max) NULL,
	[name] [nvarchar](max) NULL,
	[email] [nvarchar](max) NULL,
	[phone_number] [nvarchar](max) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_customers_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_customers_inspection](
	[ID] [varchar](max) NOT NULL,
	[Nationality] [varchar](max) NOT NULL,
	[Age] [varchar](max) NULL,
	[DaysSinceCreation] [varchar](max) NOT NULL,
	[NameHash] [varchar](max) NOT NULL,
	[DocIDHash] [varchar](max) NOT NULL,
	[AverageLeadTime] [varchar](max) NOT NULL,
	[LodgingRevenue] [varchar](max) NOT NULL,
	[OtherRevenue] [varchar](max) NOT NULL,
	[BookingsCanceled] [varchar](max) NULL,
	[BookingsNoShowed] [varchar](max) NOT NULL,
	[BookingsCheckedIn] [varchar](max) NOT NULL,
	[PersonsNights] [varchar](max) NOT NULL,
	[RoomNights] [tinyint] NOT NULL,
	[DaysSinceLastStay] [smallint] NOT NULL,
	[DaysSinceFirstStay] [smallint] NOT NULL,
	[DistributionChannel] [nvarchar](50) NOT NULL,
	[MarketSegment] [nvarchar](50) NOT NULL,
	[SRHighFloor] [bit] NOT NULL,
	[SRLowFloor] [tinyint] NOT NULL,
	[SRAccessibleRoom] [tinyint] NOT NULL,
	[SRMediumFloor] [tinyint] NOT NULL,
	[SRBathtub] [tinyint] NOT NULL,
	[SRShower] [tinyint] NOT NULL,
	[SRCrib] [bit] NOT NULL,
	[SRKingSizeBed] [bit] NOT NULL,
	[SRTwinBed] [bit] NOT NULL,
	[SRNearElevator] [tinyint] NOT NULL,
	[SRAwayFromElevator] [tinyint] NOT NULL,
	[SRNoAlcoholInMiniBar] [tinyint] NOT NULL,
	[SRQuietRoom] [tinyint] NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_dataset_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_dataset_inspection](
	[Booking_ID] [nvarchar](50) NOT NULL,
	[Hotel_Name] [nvarchar](50) NOT NULL,
	[Guest_Name] [nvarchar](50) NOT NULL,
	[Check_in_Date] [date] NOT NULL,
	[Check_out_Date] [date] NOT NULL,
	[Room_Type] [nvarchar](50) NOT NULL,
	[No_of_Guests] [tinyint] NOT NULL,
	[Country] [nvarchar](50) NOT NULL,
	[Total_Price_USD] [money] NOT NULL,
	[Payment_Status] [nvarchar](50) NOT NULL,
	[Booking_Source] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_details_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_details_inspection](
	[hotelId] [int] NOT NULL,
	[starRatingText] [nvarchar](50) NOT NULL,
	[fullAddress] [nvarchar](100) NOT NULL,
	[stateCode] [nvarchar](50) NULL,
	[checkInPolicy] [nvarchar](50) NOT NULL,
	[checkOutPolicy] [nvarchar](50) NOT NULL,
	[internetPolicy] [nvarchar](100) NULL,
	[childPolicy] [nvarchar](350) NULL,
	[petsPolicy] [nvarchar](200) NULL,
	[roomRatesPolicy] [nvarchar](100) NULL,
	[importantInfo] [nvarchar](3550) NULL,
	[description] [nvarchar](3850) NOT NULL,
	[reviewSummary] [nvarchar](450) NULL,
	[neighborhoodDescription] [nvarchar](900) NULL,
	[topAmenitiesText] [nvarchar](2050) NOT NULL,
	[topAmenityCount] [tinyint] NOT NULL,
	[amenityCategoryCount] [tinyint] NOT NULL,
	[detailImageCount] [smallint] NOT NULL,
	[collected_at] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotel_reservations_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotel_reservations_inspection](
	[Booking_ID] [nvarchar](50) NOT NULL,
	[no_of_adults] [tinyint] NOT NULL,
	[no_of_children] [tinyint] NOT NULL,
	[no_of_weekend_nights] [tinyint] NOT NULL,
	[no_of_week_nights] [tinyint] NOT NULL,
	[type_of_meal_plan] [nvarchar](50) NOT NULL,
	[required_car_parking_space] [bit] NOT NULL,
	[room_type_reserved] [nvarchar](50) NOT NULL,
	[lead_time] [smallint] NOT NULL,
	[arrival_year] [smallint] NOT NULL,
	[arrival_month] [tinyint] NOT NULL,
	[arrival_date] [tinyint] NOT NULL,
	[market_segment_type] [nvarchar](50) NOT NULL,
	[repeated_guest] [bit] NOT NULL,
	[no_of_previous_cancellations] [tinyint] NOT NULL,
	[no_of_previous_bookings_not_canceled] [tinyint] NOT NULL,
	[avg_price_per_room] [float] NOT NULL,
	[no_of_special_requests] [tinyint] NOT NULL,
	[booking_status] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_hotels_inspection]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_hotels_inspection](
	[hotelId] [int] NOT NULL,
	[name] [nvarchar](100) NOT NULL,
	[starRating] [float] NOT NULL,
	[guestRating] [float] NOT NULL,
	[reviewCount] [smallint] NOT NULL,
	[address] [nvarchar](100) NOT NULL,
	[city] [nvarchar](50) NOT NULL,
	[countryCode] [nvarchar](50) NOT NULL,
	[neighborhood] [nvarchar](100) NOT NULL,
	[latitude] [float] NOT NULL,
	[longitude] [float] NOT NULL,
	[amenityCodes] [nvarchar](100) NOT NULL,
	[amenitiesText] [nvarchar](200) NOT NULL,
	[amenityCount] [tinyint] NOT NULL,
	[description] [nvarchar](200) NULL,
	[thumbnailUrl] [nvarchar](150) NOT NULL,
	[imageCount] [tinyint] NOT NULL,
	[search_city] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Synthetic_Load_Registry]    Script Date: 15/12/2026 4:22:38 pm ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Synthetic_Load_Registry](
	[BatchCode] [varchar](50) NOT NULL,
	[TableName] [varchar](50) NOT NULL,
	[RecordID] [int] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Synthetic_Load_Registry] PRIMARY KEY CLUSTERED 
(
	[BatchCode] ASC,
	[TableName] ASC,
	[RecordID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Booking_Services] ON 

INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (4, 17, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (5, 18, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (6, 19, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (7, 20, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (8, 21, 9, 1, CAST(0.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (9, 22, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (10, 23, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (11, 24, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (12, 25, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (13, 26, 9, 1, CAST(0.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (14, 27, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (15, 28, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (16, 29, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (17, 30, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (18, 31, 9, 1, CAST(0.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (19, 32, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (20, 33, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (21, 34, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (22, 35, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (23, 36, 9, 1, CAST(0.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (24, 37, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (25, 38, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (26, 39, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (27, 40, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (28, 41, 9, 1, CAST(0.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (29, 42, 5, 1, CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (30, 43, 6, 1, CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (31, 44, 7, 1, CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (32, 45, 8, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Booking_Services] ([BookingServiceId], [BookingID], [ServiceID], [Quantity], [Subtotal]) VALUES (33, 46, 9, 1, CAST(0.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Booking_Services] OFF
GO
SET IDENTITY_INSERT [dbo].[Bookings] ON 

INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (17, 14, 1, 13, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(22500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (18, 15, 2, 14, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(33800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (19, 16, 3, 15, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(56500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (20, 17, 4, 16, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(22200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (21, 18, 5, 17, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (22, 19, 6, 18, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(55500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (23, 20, 7, 19, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(21800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (24, 21, 8, 20, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(35500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (25, 22, 9, 21, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(55200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (26, 23, 10, 22, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (27, 24, 11, 23, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(34500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (28, 25, 12, 24, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(54800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (29, 26, 13, 25, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(23500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (30, 27, 14, 26, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(34200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (31, 28, 15, 27, CAST(N'2026-12-14' AS Date), CAST(N'2026-12-17' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (32, 29, 16, 28, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(22500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (33, 30, 17, 29, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (34, 31, 18, 30, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(56500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (35, 32, 19, 31, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(22200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (36, 33, 20, 32, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (37, 34, 21, 33, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(55500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (38, 35, 22, 34, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (39, 36, 23, 35, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(35500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (40, 37, 24, 36, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(55200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (41, 38, 25, 37, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (42, 39, 26, 13, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(34500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (43, 40, 27, 14, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54800.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (44, 41, 28, 15, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(23500.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (45, 42, 29, 16, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(34200.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (46, 43, 30, 17, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (47, 44, 31, 18, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (48, 45, 32, 19, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (49, 46, 33, 20, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (50, 47, 34, 21, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (51, 48, 35, 22, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (52, 49, 36, 23, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (53, 50, 37, 24, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (54, 51, 38, 25, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (55, 52, 39, 26, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (56, 53, 40, 27, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (57, 54, 41, 28, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (58, 55, 42, 29, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (59, 56, 43, 30, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (60, 57, 44, 31, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (61, 58, 45, 32, CAST(N'2026-11-25' AS Date), CAST(N'2026-11-28' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (62, 14, 46, 33, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (63, 15, 47, 34, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (64, 16, 48, 35, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (65, 17, 49, 36, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (66, 18, 50, 37, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (67, 19, 51, 13, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (68, 20, 52, 14, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (69, 21, 53, 15, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (70, 22, 54, 16, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (71, 23, 55, 17, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (72, 24, 56, 18, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (73, 25, 57, 19, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (74, 26, 58, 20, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(21000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (75, 27, 59, 21, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(33000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (76, 28, 60, 22, CAST(N'2026-12-20' AS Date), CAST(N'2026-12-23' AS Date), N'Confirmed', CAST(54000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (77, 29, 61, 23, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(14000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (78, 30, 62, 24, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(22000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (79, 31, 63, 25, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(36000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (80, 32, 64, 26, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(14000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (81, 33, 65, 27, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(22000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (82, 34, 66, 28, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(36000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (83, 35, 67, 29, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(14000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (84, 36, 68, 30, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(22000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (85, 37, 69, 31, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(36000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (86, 38, 70, 32, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(14000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (87, 39, 71, 33, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(22000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (88, 40, 72, 34, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(36000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (89, 41, 73, 35, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(14000.00 AS Decimal(10, 2)))
INSERT [dbo].[Bookings] ([BookingID], [GuestID], [RoomNumber], [StaffID], [CheckInDate], [CheckOutDate], [BookingStatus], [TotalAmount]) VALUES (90, 42, 74, 36, CAST(N'2026-12-25' AS Date), CAST(N'2026-12-27' AS Date), N'Cancelled', CAST(22000.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Bookings] OFF
GO
SET IDENTITY_INSERT [dbo].[Guests] ON 

INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (14, N'Ahmed', N'Iqbal', N'guest1.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0001', N'DEMO-HH_FULL_DEMO_20261215-001')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (15, N'Usman', N'Mirza', N'guest2.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0002', N'DEMO-HH_FULL_DEMO_20261215-002')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (16, N'Hamza', N'Hussain', N'guest3.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0003', N'DEMO-HH_FULL_DEMO_20261215-003')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (17, N'Bilal', N'Abbasi', N'guest4.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0004', N'DEMO-HH_FULL_DEMO_20261215-004')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (18, N'Hassan', N'Raza', N'guest5.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0005', N'DEMO-HH_FULL_DEMO_20261215-005')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (19, N'Zain', N'Siddiqui', N'guest6.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0006', N'DEMO-HH_FULL_DEMO_20261215-006')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (20, N'Omar', N'Sheikh', N'guest7.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0007', N'DEMO-HH_FULL_DEMO_20261215-007')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (21, N'Saad', N'Chaudhry', N'guest8.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0008', N'DEMO-HH_FULL_DEMO_20261215-008')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (22, N'Farhan', N'Ahmed', N'guest9.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0009', N'DEMO-HH_FULL_DEMO_20261215-009')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (23, N'Ayesha', N'Qureshi', N'guest10.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0010', N'DEMO-HH_FULL_DEMO_20261215-010')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (24, N'Fatima', N'Malik', N'guest11.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0011', N'DEMO-HH_FULL_DEMO_20261215-011')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (25, N'Maryam', N'Shah', N'guest12.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0012', N'DEMO-HH_FULL_DEMO_20261215-012')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (26, N'Hira', N'Khan', N'guest13.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0013', N'DEMO-HH_FULL_DEMO_20261215-013')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (27, N'Sana', N'Butt', N'guest14.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0014', N'DEMO-HH_FULL_DEMO_20261215-014')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (28, N'Noor', N'Javed', N'guest15.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0015', N'DEMO-HH_FULL_DEMO_20261215-015')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (29, N'Ahmed', N'Iqbal', N'guest16.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0016', N'DEMO-HH_FULL_DEMO_20261215-016')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (30, N'Usman', N'Mirza', N'guest17.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0017', N'DEMO-HH_FULL_DEMO_20261215-017')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (31, N'Hamza', N'Hussain', N'guest18.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0018', N'DEMO-HH_FULL_DEMO_20261215-018')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (32, N'Bilal', N'Abbasi', N'guest19.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0019', N'DEMO-HH_FULL_DEMO_20261215-019')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (33, N'Hassan', N'Raza', N'guest20.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0020', N'DEMO-HH_FULL_DEMO_20261215-020')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (34, N'Zain', N'Siddiqui', N'guest21.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0021', N'DEMO-HH_FULL_DEMO_20261215-021')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (35, N'Omar', N'Sheikh', N'guest22.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0022', N'DEMO-HH_FULL_DEMO_20261215-022')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (36, N'Saad', N'Chaudhry', N'guest23.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0023', N'DEMO-HH_FULL_DEMO_20261215-023')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (37, N'Farhan', N'Ahmed', N'guest24.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0024', N'DEMO-HH_FULL_DEMO_20261215-024')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (38, N'Ayesha', N'Qureshi', N'guest25.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0025', N'DEMO-HH_FULL_DEMO_20261215-025')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (39, N'Fatima', N'Malik', N'guest26.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0026', N'DEMO-HH_FULL_DEMO_20261215-026')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (40, N'Maryam', N'Shah', N'guest27.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0027', N'DEMO-HH_FULL_DEMO_20261215-027')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (41, N'Hira', N'Khan', N'guest28.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0028', N'DEMO-HH_FULL_DEMO_20261215-028')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (42, N'Sana', N'Butt', N'guest29.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0029', N'DEMO-HH_FULL_DEMO_20261215-029')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (43, N'Noor', N'Javed', N'guest30.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0030', N'DEMO-HH_FULL_DEMO_20261215-030')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (44, N'Ahmed', N'Iqbal', N'guest31.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0031', N'DEMO-HH_FULL_DEMO_20261215-031')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (45, N'Usman', N'Mirza', N'guest32.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0032', N'DEMO-HH_FULL_DEMO_20261215-032')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (46, N'Hamza', N'Hussain', N'guest33.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0033', N'DEMO-HH_FULL_DEMO_20261215-033')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (47, N'Bilal', N'Abbasi', N'guest34.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0034', N'DEMO-HH_FULL_DEMO_20261215-034')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (48, N'Hassan', N'Raza', N'guest35.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0035', N'DEMO-HH_FULL_DEMO_20261215-035')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (49, N'Zain', N'Siddiqui', N'guest36.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0036', N'DEMO-HH_FULL_DEMO_20261215-036')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (50, N'Omar', N'Sheikh', N'guest37.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0037', N'DEMO-HH_FULL_DEMO_20261215-037')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (51, N'Saad', N'Chaudhry', N'guest38.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0038', N'DEMO-HH_FULL_DEMO_20261215-038')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (52, N'Farhan', N'Ahmed', N'guest39.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0039', N'DEMO-HH_FULL_DEMO_20261215-039')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (53, N'Ayesha', N'Qureshi', N'guest40.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0040', N'DEMO-HH_FULL_DEMO_20261215-040')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (54, N'Fatima', N'Malik', N'guest41.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0041', N'DEMO-HH_FULL_DEMO_20261215-041')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (55, N'Maryam', N'Shah', N'guest42.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0042', N'DEMO-HH_FULL_DEMO_20261215-042')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (56, N'Hira', N'Khan', N'guest43.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0043', N'DEMO-HH_FULL_DEMO_20261215-043')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (57, N'Sana', N'Butt', N'guest44.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0044', N'DEMO-HH_FULL_DEMO_20261215-044')
INSERT [dbo].[Guests] ([GuestID], [FirstName], [LastName], [Email], [Phone], [CNIC_Passport]) VALUES (58, N'Noor', N'Javed', N'guest45.HH_FULL_DEMO_20261215@example.invalid', N'0300-555-0045', N'DEMO-HH_FULL_DEMO_20261215-045')
SET IDENTITY_INSERT [dbo].[Guests] OFF
GO
SET IDENTITY_INSERT [dbo].[Hotel] ON 

INSERT [dbo].[Hotel] ([HotelID], [HotelName], [Address], [City], [Phone], [Email], [StarRating]) VALUES (10, N'Margalla Crown Hotel Demo HH_FULL_DEMO_20261215', N'F-6 Markaz, Jinnah Avenue', N'Islamabad', NULL, N'hotel1.HH_FULL_DEMO_20261215@example.invalid', CAST(4.5 AS Decimal(2, 1)))
INSERT [dbo].[Hotel] ([HotelID], [HotelName], [Address], [City], [Phone], [Email], [StarRating]) VALUES (11, N'Lahore Heritage Suites Demo HH_FULL_DEMO_20261215', N'Gulberg III, Main Boulevard', N'Lahore', NULL, N'hotel2.HH_FULL_DEMO_20261215@example.invalid', CAST(4.0 AS Decimal(2, 1)))
INSERT [dbo].[Hotel] ([HotelID], [HotelName], [Address], [City], [Phone], [Email], [StarRating]) VALUES (12, N'Karachi Seaview Residency Demo HH_FULL_DEMO_20261215', N'Clifton Block 5, Seaview Road', N'Karachi', NULL, N'hotel3.HH_FULL_DEMO_20261215@example.invalid', CAST(4.5 AS Decimal(2, 1)))
INSERT [dbo].[Hotel] ([HotelID], [HotelName], [Address], [City], [Phone], [Email], [StarRating]) VALUES (13, N'Peshawar Grand Palace Demo HH_FULL_DEMO_20261215', N'University Town, University Road', N'Peshawar', NULL, N'hotel4.HH_FULL_DEMO_20261215@example.invalid', CAST(4.0 AS Decimal(2, 1)))
INSERT [dbo].[Hotel] ([HotelID], [HotelName], [Address], [City], [Phone], [Email], [StarRating]) VALUES (14, N'Multan Royal Gardens Demo HH_FULL_DEMO_20261215', N'Bosan Road', N'Multan', NULL, N'hotel5.HH_FULL_DEMO_20261215@example.invalid', CAST(3.5 AS Decimal(2, 1)))
SET IDENTITY_INSERT [dbo].[Hotel] OFF
GO
SET IDENTITY_INSERT [dbo].[Maintenance] ON 

INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (4, 76, 13, N'Routine inspection completed', CAST(N'2026-12-12' AS Date), CAST(N'2026-12-15' AS Date), N'Completed')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (5, 77, 14, N'Routine inspection completed', CAST(N'2026-12-12' AS Date), CAST(N'2026-12-15' AS Date), N'Completed')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (6, 78, 15, N'Routine inspection completed', CAST(N'2026-12-12' AS Date), CAST(N'2026-12-15' AS Date), N'Completed')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (7, 79, 16, N'Routine inspection completed', CAST(N'2026-12-12' AS Date), CAST(N'2026-12-15' AS Date), N'Completed')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (8, 80, 17, N'Routine inspection completed', CAST(N'2026-12-12' AS Date), CAST(N'2026-12-15' AS Date), N'Completed')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (9, 81, 18, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (10, 82, 19, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (11, 83, 20, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (12, 84, 21, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (13, 85, 22, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (14, 86, 23, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (15, 87, 24, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (16, 88, 25, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (17, 89, 26, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (18, 90, 27, N'Air conditioning maintenance', CAST(N'2026-12-15' AS Date), NULL, N'In Progress')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (19, 91, 28, N'Plumbing inspection pending', CAST(N'2026-12-15' AS Date), NULL, N'Pending')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (20, 92, 29, N'Plumbing inspection pending', CAST(N'2026-12-15' AS Date), NULL, N'Pending')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (21, 93, 30, N'Plumbing inspection pending', CAST(N'2026-12-15' AS Date), NULL, N'Pending')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (22, 94, 31, N'Plumbing inspection pending', CAST(N'2026-12-15' AS Date), NULL, N'Pending')
INSERT [dbo].[Maintenance] ([MaintenanceID], [RoomNumber], [StaffID], [IssueDescription], [StartDate], [EndDate], [Status]) VALUES (23, 95, 32, N'Plumbing inspection pending', CAST(N'2026-12-15' AS Date), NULL, N'Pending')
SET IDENTITY_INSERT [dbo].[Maintenance] OFF
GO
SET IDENTITY_INSERT [dbo].[Payments] ON 

INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (5, 17, CAST(N'2026-12-15' AS Date), CAST(22500.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (6, 18, CAST(N'2026-12-15' AS Date), CAST(33800.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (7, 19, CAST(N'2026-12-15' AS Date), CAST(56500.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (8, 20, CAST(N'2026-12-15' AS Date), CAST(22200.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (9, 21, CAST(N'2026-12-15' AS Date), CAST(33000.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (10, 22, CAST(N'2026-12-15' AS Date), CAST(55500.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (11, 23, CAST(N'2026-12-15' AS Date), CAST(21800.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (12, 24, CAST(N'2026-12-15' AS Date), CAST(35500.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (13, 25, CAST(N'2026-12-15' AS Date), CAST(55200.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (14, 26, CAST(N'2026-12-15' AS Date), CAST(21000.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (15, 27, CAST(N'2026-12-15' AS Date), CAST(34500.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (16, 28, CAST(N'2026-12-15' AS Date), CAST(54800.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (17, 29, CAST(N'2026-12-15' AS Date), CAST(23500.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (18, 30, CAST(N'2026-12-15' AS Date), CAST(34200.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (19, 31, CAST(N'2026-12-15' AS Date), CAST(54000.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (20, 32, CAST(N'2026-12-15' AS Date), CAST(22500.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (21, 33, CAST(N'2026-12-15' AS Date), CAST(33800.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (22, 34, CAST(N'2026-12-15' AS Date), CAST(56500.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (23, 35, CAST(N'2026-12-15' AS Date), CAST(22200.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (24, 36, CAST(N'2026-12-15' AS Date), CAST(33000.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (25, 37, CAST(N'2026-12-15' AS Date), CAST(27750.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (26, 38, CAST(N'2026-12-15' AS Date), CAST(10900.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (27, 39, CAST(N'2026-12-15' AS Date), CAST(17750.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (28, 40, CAST(N'2026-12-15' AS Date), CAST(27600.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (29, 41, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (30, 42, CAST(N'2026-12-15' AS Date), CAST(17250.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (31, 43, CAST(N'2026-12-15' AS Date), CAST(27400.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (32, 44, CAST(N'2026-12-15' AS Date), CAST(11750.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (33, 45, CAST(N'2026-12-15' AS Date), CAST(17100.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (34, 46, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (35, 47, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (36, 48, CAST(N'2026-12-15' AS Date), CAST(16500.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (37, 49, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (38, 50, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (39, 51, CAST(N'2026-12-15' AS Date), CAST(16500.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (40, 52, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (41, 53, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (43, 55, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (44, 56, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (45, 57, CAST(N'2026-12-15' AS Date), CAST(16500.00 AS Decimal(10, 2)), N'Card')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (46, 58, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Online')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (47, 59, CAST(N'2026-12-15' AS Date), CAST(10500.00 AS Decimal(10, 2)), N'Bank Transfer')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (48, 60, CAST(N'2026-12-15' AS Date), CAST(16500.00 AS Decimal(10, 2)), N'Cash')
INSERT [dbo].[Payments] ([PaymentID], [BookingID], [PaymentDate], [AmountPaid], [PaymentMethod]) VALUES (49, 61, CAST(N'2026-12-15' AS Date), CAST(27000.00 AS Decimal(10, 2)), N'Card')
SET IDENTITY_INSERT [dbo].[Payments] OFF
GO
SET IDENTITY_INSERT [dbo].[Room_Types] ON 

INSERT [dbo].[Room_Types] ([TypeID], [TypeName], [BasePrice], [Capacity], [Description]) VALUES (13, N'Standard', CAST(7000.00 AS Decimal(10, 2)), 2, N'Demo standard room')
INSERT [dbo].[Room_Types] ([TypeID], [TypeName], [BasePrice], [Capacity], [Description]) VALUES (14, N'Deluxe', CAST(11000.00 AS Decimal(10, 2)), 3, N'Demo deluxe room')
INSERT [dbo].[Room_Types] ([TypeID], [TypeName], [BasePrice], [Capacity], [Description]) VALUES (15, N'Suite', CAST(18000.00 AS Decimal(10, 2)), 4, N'Demo suite')
SET IDENTITY_INSERT [dbo].[Room_Types] OFF
GO
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (1, 10, 13, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (2, 10, 14, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (3, 10, 15, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (4, 10, 13, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (5, 10, 14, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (6, 10, 15, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (7, 10, 13, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (8, 10, 14, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (9, 10, 15, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (10, 10, 13, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (11, 10, 14, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (12, 10, 15, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (13, 10, 13, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (14, 10, 14, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (15, 10, 15, 1, N'Occupied')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (16, 10, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (17, 10, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (18, 10, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (19, 10, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (20, 10, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (21, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (22, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (23, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (24, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (25, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (26, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (27, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (28, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (29, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (30, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (31, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (32, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (33, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (34, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (35, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (36, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (37, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (38, 10, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (39, 10, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (40, 10, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (41, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (42, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (43, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (44, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (45, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (46, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (47, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (48, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (49, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (50, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (51, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (52, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (53, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (54, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (55, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (56, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (57, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (58, 10, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (59, 10, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (60, 10, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (61, 10, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (62, 10, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (63, 10, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (64, 10, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (65, 10, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (66, 10, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (67, 10, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (68, 10, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (69, 10, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (70, 10, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (71, 10, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (72, 10, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (73, 10, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (74, 10, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (75, 10, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (76, 10, 13, 4, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (77, 10, 14, 4, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (78, 10, 15, 4, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (79, 10, 13, 4, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (80, 10, 14, 4, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (81, 10, 15, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (82, 10, 13, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (83, 10, 14, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (84, 10, 15, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (85, 10, 13, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (86, 10, 14, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (87, 10, 15, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (88, 10, 13, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (89, 10, 14, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (90, 10, 15, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (91, 10, 13, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (92, 10, 14, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (93, 10, 15, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (94, 10, 13, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (95, 10, 14, 5, N'Under Maintenance')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (96, 10, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (97, 10, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (98, 10, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (99, 10, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (100, 10, 13, 5, N'Available')
GO
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (101, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (102, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (103, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (104, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (105, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (106, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (107, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (108, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (109, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (110, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (111, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (112, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (113, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (114, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (115, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (116, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (117, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (118, 11, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (119, 11, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (120, 11, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (121, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (122, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (123, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (124, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (125, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (126, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (127, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (128, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (129, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (130, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (131, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (132, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (133, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (134, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (135, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (136, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (137, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (138, 11, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (139, 11, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (140, 11, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (141, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (142, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (143, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (144, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (145, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (146, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (147, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (148, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (149, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (150, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (151, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (152, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (153, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (154, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (155, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (156, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (157, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (158, 11, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (159, 11, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (160, 11, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (161, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (162, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (163, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (164, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (165, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (166, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (167, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (168, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (169, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (170, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (171, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (172, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (173, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (174, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (175, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (176, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (177, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (178, 11, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (179, 11, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (180, 11, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (181, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (182, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (183, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (184, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (185, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (186, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (187, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (188, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (189, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (190, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (191, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (192, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (193, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (194, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (195, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (196, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (197, 11, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (198, 11, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (199, 11, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (200, 11, 14, 5, N'Available')
GO
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (201, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (202, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (203, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (204, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (205, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (206, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (207, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (208, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (209, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (210, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (211, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (212, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (213, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (214, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (215, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (216, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (217, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (218, 12, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (219, 12, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (220, 12, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (221, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (222, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (223, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (224, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (225, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (226, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (227, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (228, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (229, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (230, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (231, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (232, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (233, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (234, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (235, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (236, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (237, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (238, 12, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (239, 12, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (240, 12, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (241, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (242, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (243, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (244, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (245, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (246, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (247, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (248, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (249, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (250, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (251, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (252, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (253, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (254, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (255, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (256, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (257, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (258, 12, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (259, 12, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (260, 12, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (261, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (262, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (263, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (264, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (265, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (266, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (267, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (268, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (269, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (270, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (271, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (272, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (273, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (274, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (275, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (276, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (277, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (278, 12, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (279, 12, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (280, 12, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (281, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (282, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (283, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (284, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (285, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (286, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (287, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (288, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (289, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (290, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (291, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (292, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (293, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (294, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (295, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (296, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (297, 12, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (298, 12, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (299, 12, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (300, 12, 15, 5, N'Available')
GO
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (301, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (302, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (303, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (304, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (305, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (306, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (307, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (308, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (309, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (310, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (311, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (312, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (313, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (314, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (315, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (316, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (317, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (318, 13, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (319, 13, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (320, 13, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (321, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (322, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (323, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (324, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (325, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (326, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (327, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (328, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (329, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (330, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (331, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (332, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (333, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (334, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (335, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (336, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (337, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (338, 13, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (339, 13, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (340, 13, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (341, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (342, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (343, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (344, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (345, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (346, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (347, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (348, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (349, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (350, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (351, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (352, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (353, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (354, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (355, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (356, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (357, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (358, 13, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (359, 13, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (360, 13, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (361, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (362, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (363, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (364, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (365, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (366, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (367, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (368, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (369, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (370, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (371, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (372, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (373, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (374, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (375, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (376, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (377, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (378, 13, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (379, 13, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (380, 13, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (381, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (382, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (383, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (384, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (385, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (386, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (387, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (388, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (389, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (390, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (391, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (392, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (393, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (394, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (395, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (396, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (397, 13, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (398, 13, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (399, 13, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (400, 13, 13, 5, N'Available')
GO
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (401, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (402, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (403, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (404, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (405, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (406, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (407, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (408, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (409, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (410, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (411, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (412, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (413, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (414, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (415, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (416, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (417, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (418, 14, 13, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (419, 14, 14, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (420, 14, 15, 1, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (421, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (422, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (423, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (424, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (425, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (426, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (427, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (428, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (429, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (430, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (431, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (432, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (433, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (434, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (435, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (436, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (437, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (438, 14, 15, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (439, 14, 13, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (440, 14, 14, 2, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (441, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (442, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (443, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (444, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (445, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (446, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (447, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (448, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (449, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (450, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (451, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (452, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (453, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (454, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (455, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (456, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (457, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (458, 14, 14, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (459, 14, 15, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (460, 14, 13, 3, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (461, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (462, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (463, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (464, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (465, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (466, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (467, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (468, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (469, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (470, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (471, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (472, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (473, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (474, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (475, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (476, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (477, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (478, 14, 13, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (479, 14, 14, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (480, 14, 15, 4, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (481, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (482, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (483, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (484, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (485, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (486, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (487, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (488, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (489, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (490, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (491, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (492, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (493, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (494, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (495, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (496, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (497, 14, 14, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (498, 14, 15, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (499, 14, 13, 5, N'Available')
INSERT [dbo].[Rooms] ([RoomNumber], [HotelID], [TypeID], [FloorNumber], [Status]) VALUES (500, 14, 14, 5, N'Available')
GO
SET IDENTITY_INSERT [dbo].[Services] ON 

INSERT [dbo].[Services] ([ServiceID], [ServiceName], [Cost]) VALUES (5, N'Breakfast', CAST(1500.00 AS Decimal(10, 2)))
INSERT [dbo].[Services] ([ServiceID], [ServiceName], [Cost]) VALUES (6, N'Laundry', CAST(800.00 AS Decimal(10, 2)))
INSERT [dbo].[Services] ([ServiceID], [ServiceName], [Cost]) VALUES (7, N'Airport Shuttle', CAST(2500.00 AS Decimal(10, 2)))
INSERT [dbo].[Services] ([ServiceID], [ServiceName], [Cost]) VALUES (8, N'Room Service', CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[Services] ([ServiceID], [ServiceName], [Cost]) VALUES (9, N'Parking', CAST(0.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Services] OFF
GO
SET IDENTITY_INSERT [dbo].[Staff] ON 

INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (13, 10, N'Ahmed', N'Iqbal', N'Receptionist', N'staff1.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S001')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (14, 10, N'Usman', N'Mirza', N'Receptionist', N'staff2.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S002')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (15, 10, N'Hamza', N'Hussain', N'Receptionist', N'staff3.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S003')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (16, 10, N'Bilal', N'Abbasi', N'Receptionist', N'staff4.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S004')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (17, 10, N'Hassan', N'Raza', N'Receptionist', N'staff5.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S005')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (18, 11, N'Zain', N'Siddiqui', N'Receptionist', N'staff6.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S006')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (19, 11, N'Omar', N'Sheikh', N'Receptionist', N'staff7.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S007')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (20, 11, N'Saad', N'Chaudhry', N'Receptionist', N'staff8.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S008')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (21, 11, N'Farhan', N'Ahmed', N'Receptionist', N'staff9.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S009')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (22, 11, N'Ayesha', N'Qureshi', N'Receptionist', N'staff10.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S010')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (23, 12, N'Fatima', N'Malik', N'Receptionist', N'staff11.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S011')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (24, 12, N'Maryam', N'Shah', N'Receptionist', N'staff12.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S012')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (25, 12, N'Hira', N'Khan', N'Receptionist', N'staff13.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S013')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (26, 12, N'Sana', N'Butt', N'Receptionist', N'staff14.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S014')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (27, 12, N'Noor', N'Javed', N'Receptionist', N'staff15.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S015')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (28, 13, N'Ahmed', N'Iqbal', N'Receptionist', N'staff16.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S016')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (29, 13, N'Usman', N'Mirza', N'Receptionist', N'staff17.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S017')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (30, 13, N'Hamza', N'Hussain', N'Receptionist', N'staff18.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S018')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (31, 13, N'Bilal', N'Abbasi', N'Receptionist', N'staff19.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S019')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (32, 13, N'Hassan', N'Raza', N'Receptionist', N'staff20.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S020')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (33, 14, N'Zain', N'Siddiqui', N'Receptionist', N'staff21.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S021')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (34, 14, N'Omar', N'Sheikh', N'Receptionist', N'staff22.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S022')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (35, 14, N'Saad', N'Chaudhry', N'Receptionist', N'staff23.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S023')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (36, 14, N'Farhan', N'Ahmed', N'Receptionist', N'staff24.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S024')
INSERT [dbo].[Staff] ([StaffID], [HotelID], [FirstName], [LastName], [Role], [Email], [Username]) VALUES (37, 14, N'Ayesha', N'Qureshi', N'Receptionist', N'staff25.HH_FULL_DEMO_20261215@example.invalid', N'HHDEMO_HH_FULL_DEMO_20261215_S025')
SET IDENTITY_INSERT [dbo].[Staff] OFF
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 4, CAST(N'2026-12-15T14:34:53.4221367' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 5, CAST(N'2026-12-15T14:34:53.4221367' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 6, CAST(N'2026-12-15T14:34:53.4221367' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 7, CAST(N'2026-12-15T14:34:53.4231368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 8, CAST(N'2026-12-15T14:34:53.4231368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 9, CAST(N'2026-12-15T14:34:53.4231368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 10, CAST(N'2026-12-15T14:34:53.4231368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 11, CAST(N'2026-12-15T14:34:53.4261368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 12, CAST(N'2026-12-15T14:34:53.4261368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 13, CAST(N'2026-12-15T14:34:53.4261368' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 14, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 15, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 16, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 17, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 18, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 19, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 20, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 21, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 22, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 23, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 24, CAST(N'2026-12-15T14:34:53.4271370' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 25, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 26, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 27, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 28, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 29, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 30, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 31, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 32, CAST(N'2026-12-15T14:34:53.4281369' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Booking_Services', 33, CAST(N'2026-12-15T14:34:53.4291421' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 17, CAST(N'2026-12-15T14:34:53.3975158' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 18, CAST(N'2026-12-15T14:34:53.3990190' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 19, CAST(N'2026-12-15T14:34:53.3990190' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 20, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 21, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 22, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 23, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 24, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 25, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 26, CAST(N'2026-12-15T14:34:53.4000241' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 27, CAST(N'2026-12-15T14:34:53.4015277' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 28, CAST(N'2026-12-15T14:34:53.4015277' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 29, CAST(N'2026-12-15T14:34:53.4015277' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 30, CAST(N'2026-12-15T14:34:53.4015277' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 31, CAST(N'2026-12-15T14:34:53.4015277' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 32, CAST(N'2026-12-15T14:34:53.4025324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 33, CAST(N'2026-12-15T14:34:53.4025324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 34, CAST(N'2026-12-15T14:34:53.4025324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 35, CAST(N'2026-12-15T14:34:53.4025324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 36, CAST(N'2026-12-15T14:34:53.4025324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 37, CAST(N'2026-12-15T14:34:53.4035336' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 38, CAST(N'2026-12-15T14:34:53.4035336' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 39, CAST(N'2026-12-15T14:34:53.4035336' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 40, CAST(N'2026-12-15T14:34:53.4035336' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 41, CAST(N'2026-12-15T14:34:53.4035336' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 42, CAST(N'2026-12-15T14:34:53.4045324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 43, CAST(N'2026-12-15T14:34:53.4045324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 44, CAST(N'2026-12-15T14:34:53.4045324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 45, CAST(N'2026-12-15T14:34:53.4045324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 46, CAST(N'2026-12-15T14:34:53.4055323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 47, CAST(N'2026-12-15T14:34:53.4065323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 48, CAST(N'2026-12-15T14:34:53.4065323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 49, CAST(N'2026-12-15T14:34:53.4065323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 50, CAST(N'2026-12-15T14:34:53.4065323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 51, CAST(N'2026-12-15T14:34:53.4075323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 52, CAST(N'2026-12-15T14:34:53.4075323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 53, CAST(N'2026-12-15T14:34:53.4075323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 54, CAST(N'2026-12-15T14:34:53.4075323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 55, CAST(N'2026-12-15T14:34:53.4085321' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 56, CAST(N'2026-12-15T14:34:53.4085321' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 57, CAST(N'2026-12-15T14:34:53.4085321' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 58, CAST(N'2026-12-15T14:34:53.4085321' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 59, CAST(N'2026-12-15T14:34:53.4085321' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 60, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 61, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 62, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 63, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 64, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 65, CAST(N'2026-12-15T14:34:53.4095323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 66, CAST(N'2026-12-15T14:34:53.4105323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 67, CAST(N'2026-12-15T14:34:53.4105323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 68, CAST(N'2026-12-15T14:34:53.4105323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 69, CAST(N'2026-12-15T14:34:53.4105323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 70, CAST(N'2026-12-15T14:34:53.4105323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 71, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 72, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 73, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 74, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 75, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 76, CAST(N'2026-12-15T14:34:53.4115323' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 77, CAST(N'2026-12-15T14:34:53.4125325' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 78, CAST(N'2026-12-15T14:34:53.4125325' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 79, CAST(N'2026-12-15T14:34:53.4125325' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 80, CAST(N'2026-12-15T14:34:53.4125325' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 81, CAST(N'2026-12-15T14:34:53.4125325' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 82, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 83, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 84, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 85, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 86, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 87, CAST(N'2026-12-15T14:34:53.4135324' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 88, CAST(N'2026-12-15T14:34:53.4145342' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 89, CAST(N'2026-12-15T14:34:53.4145342' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 90, CAST(N'2026-12-15T14:34:53.4145342' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Bookings', 91, CAST(N'2026-12-15T14:34:53.4145342' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 14, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 15, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 16, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 17, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 18, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 19, CAST(N'2026-12-15T14:34:53.2540720' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 20, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 21, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 22, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 23, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 24, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 25, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 26, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 27, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 28, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 29, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 30, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 31, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 32, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 33, CAST(N'2026-12-15T14:34:53.2550719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 34, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 35, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 36, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 37, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 38, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 39, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 40, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 41, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 42, CAST(N'2026-12-15T14:34:53.2560719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 43, CAST(N'2026-12-15T14:34:53.2590719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 44, CAST(N'2026-12-15T14:34:53.2590719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 45, CAST(N'2026-12-15T14:34:53.2590719' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 46, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 47, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 48, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 49, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 50, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 51, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 52, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 53, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 54, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 55, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 56, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 57, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Guests', 58, CAST(N'2026-12-15T14:34:53.2600743' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Hotel', 10, CAST(N'2026-12-15T14:34:53.0975506' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Hotel', 11, CAST(N'2026-12-15T14:34:53.0985507' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Hotel', 12, CAST(N'2026-12-15T14:34:53.0985507' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Hotel', 13, CAST(N'2026-12-15T14:34:53.0985507' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Hotel', 14, CAST(N'2026-12-15T14:34:53.0995510' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 4, CAST(N'2026-12-15T14:34:53.5703399' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 5, CAST(N'2026-12-15T14:34:53.5733962' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 6, CAST(N'2026-12-15T14:34:53.5733962' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 7, CAST(N'2026-12-15T14:34:53.5733962' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 8, CAST(N'2026-12-15T14:34:53.5733962' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 9, CAST(N'2026-12-15T14:34:53.5733962' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 10, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 11, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 12, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 13, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 14, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 15, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 16, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 17, CAST(N'2026-12-15T14:34:53.5743942' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 18, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 19, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 20, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 21, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 22, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Maintenance', 23, CAST(N'2026-12-15T14:34:53.5753950' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 5, CAST(N'2026-12-15T14:34:53.5460629' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 6, CAST(N'2026-12-15T14:34:53.5460629' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 7, CAST(N'2026-12-15T14:34:53.5460629' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 8, CAST(N'2026-12-15T14:34:53.5475666' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 9, CAST(N'2026-12-15T14:34:53.5475666' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 10, CAST(N'2026-12-15T14:34:53.5475666' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 11, CAST(N'2026-12-15T14:34:53.5475666' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 12, CAST(N'2026-12-15T14:34:53.5475666' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 13, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 14, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 15, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 16, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 17, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 18, CAST(N'2026-12-15T14:34:53.5486012' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 19, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 20, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 21, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 22, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 23, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 24, CAST(N'2026-12-15T14:34:53.5496728' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 25, CAST(N'2026-12-15T14:34:53.5523401' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 26, CAST(N'2026-12-15T14:34:53.5523401' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 27, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 28, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 29, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 30, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 31, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 32, CAST(N'2026-12-15T14:34:53.5536514' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 33, CAST(N'2026-12-15T14:34:53.5546510' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 34, CAST(N'2026-12-15T14:34:53.5556532' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 35, CAST(N'2026-12-15T14:34:53.5556532' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 36, CAST(N'2026-12-15T14:34:53.5556532' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 37, CAST(N'2026-12-15T14:34:53.5566528' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 38, CAST(N'2026-12-15T14:34:53.5566528' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 39, CAST(N'2026-12-15T14:34:53.5566528' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 40, CAST(N'2026-12-15T14:34:53.5566528' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 41, CAST(N'2026-12-15T14:34:53.5576524' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 42, CAST(N'2026-12-15T14:34:53.5576524' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 43, CAST(N'2026-12-15T14:34:53.5576524' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 44, CAST(N'2026-12-15T14:34:53.5576524' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 45, CAST(N'2026-12-15T14:34:53.5576524' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 46, CAST(N'2026-12-15T14:34:53.5586515' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 47, CAST(N'2026-12-15T14:34:53.5586515' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 48, CAST(N'2026-12-15T14:34:53.5586515' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Payments', 49, CAST(N'2026-12-15T14:34:53.5586515' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Room_Types', 13, CAST(N'2026-12-15T14:34:53.1095621' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Room_Types', 14, CAST(N'2026-12-15T14:34:53.1095621' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Room_Types', 15, CAST(N'2026-12-15T14:34:53.1095621' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 1, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 2, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 3, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 4, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 5, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 6, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 7, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 8, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 9, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 10, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 11, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 12, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 13, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 14, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 15, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 16, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 17, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 18, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 19, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 20, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 21, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 22, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 23, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 24, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 25, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 26, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 27, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 28, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 29, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 30, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 31, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 32, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 33, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 34, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 35, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 36, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 37, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 38, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 39, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 40, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 41, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 42, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 43, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 44, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 45, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 46, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 47, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 48, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 49, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 50, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 51, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 52, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 53, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 54, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 55, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 56, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 57, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 58, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 59, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 60, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 61, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 62, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 63, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 64, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 65, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 66, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 67, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 68, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 69, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 70, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 71, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 72, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 73, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 74, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 75, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 76, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 77, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 78, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 79, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 80, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 81, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 82, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 83, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 84, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 85, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 86, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 87, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 88, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 89, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 90, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 91, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 92, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 93, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 94, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 95, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 96, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 97, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 98, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 99, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 100, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 101, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 102, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 103, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 104, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 105, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 106, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 107, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 108, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 109, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 110, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 111, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 112, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 113, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 114, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 115, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 116, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 117, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 118, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 119, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 120, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 121, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 122, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 123, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 124, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 125, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 126, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 127, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 128, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 129, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 130, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 131, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 132, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 133, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 134, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 135, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 136, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 137, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 138, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 139, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 140, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 141, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 142, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 143, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 144, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 145, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 146, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 147, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 148, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 149, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 150, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 151, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 152, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 153, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 154, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 155, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 156, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 157, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 158, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 159, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 160, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 161, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 162, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 163, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 164, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 165, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 166, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 167, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 168, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 169, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 170, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 171, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 172, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 173, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 174, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 175, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 176, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 177, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 178, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 179, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 180, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 181, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 182, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 183, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 184, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 185, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 186, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 187, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 188, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 189, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 190, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 191, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 192, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 193, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 194, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 195, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 196, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 197, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 198, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 199, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 200, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 201, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 202, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 203, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 204, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 205, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 206, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 207, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 208, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 209, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 210, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 211, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 212, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 213, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 214, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 215, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 216, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 217, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 218, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 219, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 220, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 221, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 222, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 223, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 224, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 225, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 226, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 227, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 228, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 229, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 230, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 231, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 232, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 233, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 234, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 235, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 236, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 237, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 238, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 239, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 240, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 241, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 242, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 243, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 244, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 245, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 246, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 247, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 248, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 249, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 250, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 251, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 252, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 253, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 254, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 255, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 256, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 257, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 258, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 259, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 260, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 261, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 262, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 263, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 264, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 265, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 266, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 267, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 268, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 269, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 270, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 271, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 272, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 273, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 274, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 275, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 276, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 277, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 278, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 279, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 280, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 281, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 282, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 283, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 284, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 285, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 286, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 287, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 288, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 289, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 290, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 291, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 292, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 293, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 294, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 295, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 296, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 297, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 298, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 299, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 300, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 301, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 302, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 303, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 304, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 305, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 306, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 307, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 308, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 309, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 310, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 311, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 312, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 313, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 314, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 315, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 316, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 317, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 318, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 319, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 320, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 321, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 322, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 323, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 324, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 325, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 326, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 327, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 328, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 329, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 330, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 331, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 332, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 333, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 334, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 335, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 336, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 337, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 338, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 339, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 340, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 341, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 342, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 343, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 344, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 345, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 346, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 347, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 348, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 349, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 350, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 351, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 352, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 353, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 354, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 355, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 356, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 357, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 358, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 359, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 360, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 361, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 362, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 363, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 364, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 365, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 366, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 367, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 368, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 369, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 370, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 371, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 372, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 373, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 374, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 375, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 376, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 377, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 378, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 379, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 380, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 381, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 382, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 383, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 384, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 385, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 386, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 387, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 388, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 389, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 390, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 391, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 392, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 393, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 394, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 395, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 396, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 397, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 398, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 399, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 400, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 401, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 402, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 403, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 404, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 405, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 406, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 407, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 408, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 409, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 410, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 411, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 412, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 413, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 414, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 415, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 416, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 417, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 418, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 419, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 420, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 421, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 422, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 423, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 424, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 425, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 426, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 427, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 428, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 429, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 430, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 431, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 432, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 433, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 434, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 435, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 436, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 437, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 438, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 439, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 440, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 441, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 442, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 443, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 444, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 445, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 446, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 447, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 448, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 449, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 450, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 451, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 452, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 453, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 454, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 455, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 456, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 457, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 458, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 459, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 460, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 461, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 462, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 463, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 464, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 465, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 466, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 467, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 468, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 469, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 470, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 471, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 472, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 473, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 474, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 475, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 476, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 477, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
GO
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 478, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 479, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 480, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 481, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 482, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 483, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 484, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 485, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 486, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 487, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 488, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 489, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 490, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 491, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 492, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 493, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 494, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 495, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 496, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 497, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 498, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 499, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Rooms', 500, CAST(N'2026-12-15T14:34:53.1773196' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Services', 5, CAST(N'2026-12-15T14:34:53.2114778' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Services', 6, CAST(N'2026-12-15T14:34:53.2114778' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Services', 7, CAST(N'2026-12-15T14:34:53.2114778' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Services', 8, CAST(N'2026-12-15T14:34:53.2114778' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Services', 9, CAST(N'2026-12-15T14:34:53.2114778' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 13, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 14, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 15, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 16, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 17, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 18, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 19, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 20, CAST(N'2026-12-15T14:34:53.2410577' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 21, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 22, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 23, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 24, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 25, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 26, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 27, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 28, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 29, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 30, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 31, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 32, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 33, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 34, CAST(N'2026-12-15T14:34:53.2420572' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 35, CAST(N'2026-12-15T14:34:53.2430565' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 36, CAST(N'2026-12-15T14:34:53.2430565' AS DateTime2))
INSERT [dbo].[Synthetic_Load_Registry] ([BatchCode], [TableName], [RecordID], [CreatedAt]) VALUES (N'HH_FULL_DEMO_20261215', N'Staff', 37, CAST(N'2026-12-15T14:34:53.2430565' AS DateTime2))
GO
ALTER TABLE [dbo].[Synthetic_Load_Registry] ADD  DEFAULT (sysdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Booking_Services]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Services_Bookings] FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Booking_Services] CHECK CONSTRAINT [FK_Booking_Services_Bookings]
GO
ALTER TABLE [dbo].[Booking_Services]  WITH CHECK ADD  CONSTRAINT [FK_Booking_Services_Services] FOREIGN KEY([ServiceID])
REFERENCES [dbo].[Services] ([ServiceID])
GO
ALTER TABLE [dbo].[Booking_Services] CHECK CONSTRAINT [FK_Booking_Services_Services]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_Guests] FOREIGN KEY([GuestID])
REFERENCES [dbo].[Guests] ([GuestID])
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [FK_Bookings_Guests]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_Rooms] FOREIGN KEY([RoomNumber])
REFERENCES [dbo].[Rooms] ([RoomNumber])
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [FK_Bookings_Rooms]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_Staff] FOREIGN KEY([StaffID])
REFERENCES [dbo].[Staff] ([StaffID])
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [FK_Bookings_Staff]
GO
ALTER TABLE [dbo].[Maintenance]  WITH CHECK ADD  CONSTRAINT [FK_Maintenance_Rooms] FOREIGN KEY([RoomNumber])
REFERENCES [dbo].[Rooms] ([RoomNumber])
GO
ALTER TABLE [dbo].[Maintenance] CHECK CONSTRAINT [FK_Maintenance_Rooms]
GO
ALTER TABLE [dbo].[Maintenance]  WITH CHECK ADD  CONSTRAINT [FK_Maintenance_Staff] FOREIGN KEY([StaffID])
REFERENCES [dbo].[Staff] ([StaffID])
GO
ALTER TABLE [dbo].[Maintenance] CHECK CONSTRAINT [FK_Maintenance_Staff]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [FK_Payments_Bookings] FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [FK_Payments_Bookings]
GO
ALTER TABLE [dbo].[Rooms]  WITH CHECK ADD  CONSTRAINT [FK_Rooms_Hotel] FOREIGN KEY([HotelID])
REFERENCES [dbo].[Hotel] ([HotelID])
GO
ALTER TABLE [dbo].[Rooms] CHECK CONSTRAINT [FK_Rooms_Hotel]
GO
ALTER TABLE [dbo].[Rooms]  WITH CHECK ADD  CONSTRAINT [FK_Rooms_Room_Types] FOREIGN KEY([TypeID])
REFERENCES [dbo].[Room_Types] ([TypeID])
GO
ALTER TABLE [dbo].[Rooms] CHECK CONSTRAINT [FK_Rooms_Room_Types]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Hotel] FOREIGN KEY([HotelID])
REFERENCES [dbo].[Hotel] ([HotelID])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Hotel]
GO
ALTER TABLE [dbo].[Booking_Services]  WITH CHECK ADD  CONSTRAINT [CK_BS_Qty] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[Booking_Services] CHECK CONSTRAINT [CK_BS_Qty]
GO
ALTER TABLE [dbo].[Booking_Services]  WITH CHECK ADD  CONSTRAINT [CK_BS_SUB] CHECK  (([Subtotal]>=(0)))
GO
ALTER TABLE [dbo].[Booking_Services] CHECK CONSTRAINT [CK_BS_SUB]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [CK_Booking_Total] CHECK  (([TotalAmount]>=(0)))
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [CK_Booking_Total]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [CK_Bookings_Dates] CHECK  (([CheckOutDate]>[CheckInDate]))
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [CK_Bookings_Dates]
GO
ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD  CONSTRAINT [CK_Bookings_Status] CHECK  (([BookingStatus]='Cancelled' OR [BookingStatus]='Confirmed'))
GO
ALTER TABLE [dbo].[Bookings] CHECK CONSTRAINT [CK_Bookings_Status]
GO
ALTER TABLE [dbo].[Hotel]  WITH CHECK ADD  CONSTRAINT [CK_Hotel_Star] CHECK  (([StarRating]>=(1) AND [StarRating]<=(5)))
GO
ALTER TABLE [dbo].[Hotel] CHECK CONSTRAINT [CK_Hotel_Star]
GO
ALTER TABLE [dbo].[Maintenance]  WITH CHECK ADD  CONSTRAINT [CK_Maint_Dates] CHECK  (([EndDate] IS NULL OR [EndDate]>=[StartDate]))
GO
ALTER TABLE [dbo].[Maintenance] CHECK CONSTRAINT [CK_Maint_Dates]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [CK_Payments_Amount] CHECK  (([AmountPaid]>=(0)))
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [CK_Payments_Amount]
GO
ALTER TABLE [dbo].[Room_Types]  WITH CHECK ADD  CONSTRAINT [CK_RoomTypes_Cap] CHECK  (([Capacity]>(0)))
GO
ALTER TABLE [dbo].[Room_Types] CHECK CONSTRAINT [CK_RoomTypes_Cap]
GO
ALTER TABLE [dbo].[Room_Types]  WITH CHECK ADD  CONSTRAINT [CK_RoomTypes_Price] CHECK  (([BasePrice]>=(0)))
GO
ALTER TABLE [dbo].[Room_Types] CHECK CONSTRAINT [CK_RoomTypes_Price]
GO
ALTER TABLE [dbo].[Rooms]  WITH CHECK ADD  CONSTRAINT [CK_Rooms_Status] CHECK  (([Status]='Under Maintenance' OR [Status]='Occupied' OR [Status]='Available'))
GO
ALTER TABLE [dbo].[Rooms] CHECK CONSTRAINT [CK_Rooms_Status]
GO
ALTER TABLE [dbo].[Services]  WITH CHECK ADD  CONSTRAINT [CK_Services_Cost] CHECK  (([Cost]>=(0)))
GO
ALTER TABLE [dbo].[Services] CHECK CONSTRAINT [CK_Services_Cost]
GO
