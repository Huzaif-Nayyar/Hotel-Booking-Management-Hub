#include "mainwindow.h"
#include "ui_mainwindow.h"

#include "bookingdialog.h"
#include "bookingservicedialog.h"
#include "guestdialog.h"
#include "hoteldialog.h"
#include "maintenancedialog.h"
#include "paymentdialog.h"
#include "roomdialog.h"
#include "roomtypedialog.h"
#include "servicedialog.h"
#include "staffdialog.h"

#include <QAbstractItemView>
#include <QComboBox>
#include <QDate>
#include <QEvent>
#include <QHeaderView>
#include <QKeyEvent>
#include <QLabel>
#include <QLineEdit>
#include <QList>
#include <QMessageBox>
#include <QPushButton>
#include <QRegularExpression>
#include <QSignalBlocker>
#include <QSqlDatabase>
#include <QSqlError>
#include <QSqlQuery>
#include <QSqlQueryModel>
#include <QTableView>
#include <functional>
#include <utility>

namespace {

class DeleteKeyFilter final : public QObject            // delete button sa data delete hoga
{
public:
    explicit DeleteKeyFilter(std::function<void(QTableView *)> onDelete, QObject *parent = nullptr)
        : QObject(parent)
        , m_onDelete(std::move(onDelete))
    {
    }

protected:
    bool eventFilter(QObject *watched, QEvent *event) override
    {
        if (event->type() == QEvent::KeyPress) {
            auto *keyEvent = static_cast<QKeyEvent *>(event);
            if (keyEvent->key() == Qt::Key_Delete) {
                if (auto *table = qobject_cast<QTableView *>(watched)) {
                    m_onDelete(table);
                    return true;
                }
            }
        }
        return QObject::eventFilter(watched, event);
    }

private:
    std::function<void(QTableView *)> m_onDelete;
};

QString formatDatabaseError(const QSqlError &error)         // database error ko dikhaya taka samgh aajaya
{
    QString raw = error.databaseText().trimmed();
    if (raw.isEmpty()) {
        raw = error.text().trimmed();
    }


    raw.remove(QRegularExpression(QStringLiteral(R"((\[[^\]]*\])+)")));
    raw.remove(QRegularExpression(QStringLiteral(R"(Executing SQL directly;\s*no cursor\.)"), QRegularExpression::CaseInsensitiveOption));
    raw.remove(QRegularExpression(QStringLiteral(R"(,\s*[0-9A-Za-z]{5}(?:;[0-9A-Za-z]{5})*\s*$)")));
    raw = raw.simplified().trimmed();

    if (raw.contains(QStringLiteral("REFERENCE constraint"), Qt::CaseInsensitive) ||
        raw.contains(QStringLiteral("FOREIGN KEY"), Qt::CaseInsensitive)) {
        return QObject::tr("This record cannot be deleted because it is referenced by other records in the system.");
    }

    if (raw.isEmpty()) {
        return QObject::tr("An unexpected database error occurred.");
    }

    return raw;
}

QString formatSqlDateForDialog(const QVariant &value)// format sai kara ga date ka
{
    if (value.isNull() || !value.isValid()) {
        return QString();
    }

    QDate date = value.toDate();
    if (!date.isValid()) {
        date = QDate::fromString(value.toString().left(10), QStringLiteral("yyyy-MM-dd"));
    }
    return date.isValid() ? date.toString(QStringLiteral("dd-MM-yyyy")) : QString();
}

void configureTableView(QTableView *table)  // table settings
{
    if (!table) {
        return;
    }

    table->setSelectionBehavior(QAbstractItemView::SelectRows);
    table->setSelectionMode(QAbstractItemView::SingleSelection);
    table->setAlternatingRowColors(true);
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->verticalHeader()->setVisible(false);
    table->horizontalHeader()->setSectionResizeMode(QHeaderView::Stretch);
    table->horizontalHeader()->setMinimumSectionSize(80);
    table->setHorizontalScrollBarPolicy(Qt::ScrollBarAsNeeded);
}

bool executeAndBindModel(QSqlQueryModel *model, QSqlQuery &query, QString *errorMessage = nullptr)
{
    if (!model) {
        return false;
    }

    if (!query.exec()) {
        if (errorMessage) {
            *errorMessage = formatDatabaseError(query.lastError());     // query error and stuff
        }
        return false;
    }

    model->setQuery(std::move(query));
    if (model->lastError().isValid()) {
        if (errorMessage) {
            *errorMessage = formatDatabaseError(model->lastError());
        }
        return false;
    }

    return true;
}

} // namespace

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::MainWindow)
{
    ui->setupUi(this);

    // Qt Designer has "Search..." set as literal text instead of placeholderText on search inputs;
    // clear it on startup so initial table loads are not filtered by "%Search...%".
    auto setupSearchInput = [](QLineEdit *edit, const QString &placeholder) {
        if (!edit) {
            return;
        }
        if (edit->text().trimmed().compare(QStringLiteral("Search..."), Qt::CaseInsensitive) == 0) {
            edit->clear();
        }
        if (edit->placeholderText().isEmpty()) {
            edit->setPlaceholderText(placeholder);
        }
    };

    setupSearchInput(ui->txtSearchStaff, tr("Search..."));
    setupSearchInput(ui->txtSearchGuest, tr("Search..."));      // earch text remove kar dya ha is sa
    setupSearchInput(ui->txtSearchBooking, tr("Search..."));

    staffModel = new QSqlQueryModel(this);
    hotelModel = new QSqlQueryModel(this);
    roomModel = new QSqlQueryModel(this);
    roomTypeModel = new QSqlQueryModel(this);
    maintenanceModel = new QSqlQueryModel(this);
    guestModel = new QSqlQueryModel(this);
    bookingModel = new QSqlQueryModel(this);
    serviceModel = new QSqlQueryModel(this);
    bookingServiceModel = new QSqlQueryModel(this);
    paymentModel = new QSqlQueryModel(this);
    recentBookingModel = new QSqlQueryModel(this);

    ui->tableStaff->setModel(staffModel);
    ui->tableHotels->setModel(hotelModel);
    ui->tableRooms->setModel(roomModel);
    ui->tableRoomTypes->setModel(roomTypeModel);
    ui->tableMaintenance->setModel(maintenanceModel);
    ui->tableGuests->setModel(guestModel);
    ui->tableBookings->setModel(bookingModel);
    ui->tableServices->setModel(serviceModel);
    ui->tableServices_4->setModel(bookingServiceModel);
    ui->tableServices_5->setModel(paymentModel);
    ui->tableRecentBookings->setModel(recentBookingModel);

    const QList<QTableView *> allTables = {
        ui->tableRecentBookings,
        ui->tableStaff,
        ui->tableHotels,
        ui->tableRooms,
        ui->tableRoomTypes,
        ui->tableMaintenance,
        ui->tableGuests,
        ui->tableBookings,
        ui->tableServices,
        ui->tableServices_4,
        ui->tableServices_5
    };

    for (QTableView *table : allTables) {
        configureTableView(table);
    }

    auto *deleteFilter = new DeleteKeyFilter(
        [this](QTableView *table) { deleteRecordForTable(table); },
        this
        );

    const QList<QTableView *> editableTables = {
        ui->tableStaff,
        ui->tableHotels,
        ui->tableRooms,
        ui->tableRoomTypes,
        ui->tableMaintenance,
        ui->tableGuests,
        ui->tableBookings,
        ui->tableServices,
        ui->tableServices_4,
        ui->tableServices_5
    };

    for (QTableView *table : editableTables) {
        table->installEventFilter(deleteFilter);
        connect(table, &QTableView::doubleClicked, this, [this, table](const QModelIndex &) {
            editRecordForTable(table);
        });
    }

    ui->lblCurrentDate->setText(QDate::currentDate().toString(QStringLiteral("dddd, dd MMMM yyyy")));

    auto switchPage = [this](int index, const QString &title) {
        ui->mainStackedWidget->setCurrentIndex(index);
        ui->lblPageTitle->setText(title);
    };

    connect(ui->btnDashboard, &QPushButton::clicked, this, [switchPage]() {
        switchPage(0, tr("Dashboard"));
    });
    connect(ui->btnStaff, &QPushButton::clicked, this, [switchPage]() {
        switchPage(1, tr("Staff Management"));
    });
    connect(ui->btnHotelsRooms, &QPushButton::clicked, this, [switchPage]() {
        switchPage(2, tr("Hotels & Rooms"));
    });
    connect(ui->btnGuests, &QPushButton::clicked, this, [switchPage]() {
        switchPage(3, tr("Guest Management"));
    });
    connect(ui->btnBookings, &QPushButton::clicked, this, [switchPage]() {
        switchPage(4, tr("Booking Management"));
    });
    connect(ui->btnServicesBilling, &QPushButton::clicked, this, [switchPage]() {
        switchPage(5, tr("Services & Billing"));
    });
    connect(ui->btnExit, &QPushButton::clicked, this, &MainWindow::close);

    switchPage(0, tr("Dashboard"));

    connect(ui->cmbHotelFilter, QOverload<int>::of(&QComboBox::currentIndexChanged), this, [this](int) {
        selectedHotelID = ui->cmbHotelFilter->currentData().toInt();
        loadAllTables();
        updateDashboardMetrics();
    });

    // Search actions (Staff, Guests, Bookings)
    connect(ui->btnSearchStaff, &QPushButton::clicked, this, [this]() {
        loadAllTables();
    });
    connect(ui->txtSearchStaff, &QLineEdit::returnPressed, this, [this]() {
        loadAllTables();
    });

    connect(ui->btnSearchGuest, &QPushButton::clicked, this, [this]() {
        loadAllTables();
    });
    connect(ui->txtSearchGuest, &QLineEdit::returnPressed, this, [this]() {
        loadAllTables();
    });

    connect(ui->btnSearchBooking, &QPushButton::clicked, this, [this]() {
        loadAllTables();
    });
    connect(ui->txtSearchBooking, &QLineEdit::returnPressed, this, [this]() {
        loadAllTables();
    });

    // Add actions
    connect(ui->btnAddStaff, &QPushButton::clicked, this, [this]() {
        StaffDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddHotel, &QPushButton::clicked, this, [this]() {
        HotelDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadHotelFilter();
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddRoom, &QPushButton::clicked, this, [this]() {
        RoomDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddRoomType, &QPushButton::clicked, this, [this]() {
        RoomTypeDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddMaintenance, &QPushButton::clicked, this, [this]() {
        MaintenanceDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddGuest, &QPushButton::clicked, this, [this]() {
        GuestDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddBooking, &QPushButton::clicked, this, [this]() {
        BookingDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddService, &QPushButton::clicked, this, [this]() {
        ServiceDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddBookingService, &QPushButton::clicked, this, [this]() {
        BookingServiceDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    connect(ui->btnAddPayment, &QPushButton::clicked, this, [this]() {
        PaymentDialog dialog(this);
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    });

    if (connectToDatabase()) {
        loadHotelFilter();
        loadAllTables();
        updateDashboardMetrics();
    }
}

MainWindow::~MainWindow()
{
    delete ui;
}

bool MainWindow::connectToDatabase()
{
    QSqlDatabase db = QSqlDatabase::contains()
    ? QSqlDatabase::database()
    : QSqlDatabase::addDatabase(QStringLiteral("QODBC"));

    if (!db.isOpen()) {
        db.setDatabaseName(
            QStringLiteral("Driver={ODBC Driver 18 for SQL Server};"
                           "Server=localhost;"
                           "Database=hotelhub;"
                           "Trusted_Connection=Yes;"
                           "Encrypt=No;")
            );

        if (!db.open()) {
            QMessageBox::critical(
                this,
                tr("Database Connection Error"),
                tr("Failed to connect to SQL Server:\n%1").arg(formatDatabaseError(db.lastError()))
                );
            return false;
        }
    }

    return true;
}

void MainWindow::loadHotelFilter()
{
    if (!QSqlDatabase::database().isOpen()) {
        return;
    }

    const int previousHotelID = selectedHotelID;

    QSignalBlocker blocker(ui->cmbHotelFilter);
    ui->cmbHotelFilter->clear();
    ui->cmbHotelFilter->addItem(tr("All Hotels"), 0);

    QSqlQuery query;
    if (!query.exec(QStringLiteral("SELECT HotelID, HotelName FROM Hotel ORDER BY HotelName"))) {
        QMessageBox::warning(
            this,
            tr("Load Error"),
            tr("Could not load hotel filter:\n%1").arg(formatDatabaseError(query.lastError()))
            );
        return;
    }

    while (query.next()) {
        ui->cmbHotelFilter->addItem(query.value(1).toString(), query.value(0).toInt());
    }

    const int restoredIndex = ui->cmbHotelFilter->findData(previousHotelID);
    if (restoredIndex >= 0) {
        ui->cmbHotelFilter->setCurrentIndex(restoredIndex);
        selectedHotelID = previousHotelID;
    } else {
        ui->cmbHotelFilter->setCurrentIndex(0);
        selectedHotelID = 0;
    }
}

void MainWindow::loadAllTables()
{
    if (!QSqlDatabase::database().isOpen()) {
        return;
    }

    QStringList loadErrors;
    QString err;

    // 1. Staff (filtered by selectedHotelID + prepared search)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT s.StaffID AS [Staff ID], "
            "       s.FirstName AS [First Name], "
            "       s.LastName AS [Last Name], "
            "       h.HotelName AS [Hotel], "
            "       s.Role, "
            "       s.Email, "
            "       s.Username "
            "FROM Staff s "
            "INNER JOIN Hotel h ON s.HotelID = h.HotelID "
            "WHERE 1 = 1"
            );

        const QString search = ui->txtSearchStaff->text().trimmed();
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" AND s.HotelID = :hotelID");
        }
        if (!search.isEmpty()) {
            sql += QStringLiteral(
                " AND (CAST(s.StaffID AS NVARCHAR(20)) LIKE :search "
                " OR s.FirstName LIKE :search "
                " OR s.LastName LIKE :search "
                " OR h.HotelName LIKE :search "
                " OR s.Role LIKE :search "
                " OR ISNULL(s.Email, '') LIKE :search "
                " OR s.Username LIKE :search)"
                );
        }
        sql += QStringLiteral(" ORDER BY s.StaffID");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!search.isEmpty()) {
            q.bindValue(QStringLiteral(":search"), QStringLiteral("%") + search + QStringLiteral("%"));
        }

        if (!executeAndBindModel(staffModel, q, &err)) {
            loadErrors << tr("Staff: %1").arg(err);
        }
    }

    // 2. Hotels (global)
    {
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT HotelID AS [Hotel ID], "
            "       HotelName AS [Hotel Name], "
            "       Address, "
            "       City, "
            "       Phone, "
            "       Email, "
            "       StarRating AS [Star Rating] "
            "FROM Hotel "
            "ORDER BY HotelID"
            ));
        if (!executeAndBindModel(hotelModel, q, &err)) {
            loadErrors << tr("Hotels: %1").arg(err);
        }
    }

    // 3. Rooms (filtered by selectedHotelID)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT RoomNumber AS [Room Number], "
            "       HotelName AS [Hotel], "
            "       City, "
            "       TypeName AS [Room Type], "
            "       BasePrice AS [Base Price], "
            "       Capacity, "
            "       FloorNumber AS [Floor], "
            "       Status "
            "FROM vw_HotelRoomDetails"
            );
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" WHERE HotelID = :hotelID");
        }
        sql += QStringLiteral(" ORDER BY RoomNumber");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!executeAndBindModel(roomModel, q, &err)) {
            loadErrors << tr("Rooms: %1").arg(err);
        }
    }

    // 4. Room Types (global)
    {
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT TypeID AS [Type ID], "
            "       TypeName AS [Room Type], "
            "       BasePrice AS [Base Price], "
            "       Capacity, "
            "       Description "
            "FROM Room_Types "
            "ORDER BY TypeID"
            ));
        if (!executeAndBindModel(roomTypeModel, q, &err)) {
            loadErrors << tr("Room Types: %1").arg(err);
        }
    }

    // 5. Maintenance (filtered by selectedHotelID)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT MaintenanceID AS [Maintenance ID], "
            "       RoomNumber AS [Room Number], "
            "       HotelName AS [Hotel], "
            "       StaffName AS [Staff], "
            "       IssueDescription AS [Issue Description], "
            "       StartDate AS [Start Date], "
            "       EndDate AS [End Date], "
            "       Status "
            "FROM vw_MaintenanceDetails"
            );
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" WHERE HotelID = :hotelID");
        }
        sql += QStringLiteral(" ORDER BY MaintenanceID DESC");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!executeAndBindModel(maintenanceModel, q, &err)) {
            loadErrors << tr("Maintenance: %1").arg(err);
        }
    }

    // 6. Guests (global + prepared search)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT GuestID AS [Guest ID], "
            "       FirstName AS [First Name], "
            "       LastName AS [Last Name], "
            "       Email, "
            "       Phone, "
            "       CNIC_Passport AS [CNIC / Passport] "
            "FROM Guests "
            "WHERE 1 = 1"
            );

        const QString search = ui->txtSearchGuest->text().trimmed();
        if (!search.isEmpty()) {
            sql += QStringLiteral(
                " AND (CAST(GuestID AS NVARCHAR(20)) LIKE :search "
                " OR FirstName LIKE :search "
                " OR LastName LIKE :search "
                " OR Email LIKE :search "
                " OR Phone LIKE :search "
                " OR CNIC_Passport LIKE :search)"
                );
        }
        sql += QStringLiteral(" ORDER BY GuestID");

        q.prepare(sql);
        if (!search.isEmpty()) {
            q.bindValue(QStringLiteral(":search"), QStringLiteral("%") + search + QStringLiteral("%"));
        }
        if (!executeAndBindModel(guestModel, q, &err)) {
            loadErrors << tr("Guests: %1").arg(err);
        }
    }

    // 7. Bookings (vw_BookingDetails, filtered by selectedHotelID via Rooms + prepared search)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT b.BookingID AS [Booking ID], "
            "       b.GuestName AS [Guest], "
            "       b.GuestPhone AS [Phone], "
            "       b.RoomNumber AS [Room Number], "
            "       b.HotelName AS [Hotel], "
            "       b.CheckInDate AS [Check-In], "
            "       b.CheckOutDate AS [Check-Out], "
            "       b.BookingStatus AS [Status], "
            "       b.TotalAmount AS [Total Amount], "
            "       b.StaffName AS [Staff] "
            "FROM vw_BookingDetails b "
            "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber "
            "WHERE 1 = 1"
            );

        const QString search = ui->txtSearchBooking->text().trimmed();
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" AND r.HotelID = :hotelID");
        }
        if (!search.isEmpty()) {
            sql += QStringLiteral(
                " AND (CAST(b.BookingID AS NVARCHAR(20)) LIKE :search "
                " OR b.GuestName LIKE :search "
                " OR ISNULL(b.GuestEmail, '') LIKE :search "
                " OR ISNULL(b.GuestPhone, '') LIKE :search "
                " OR CAST(b.RoomNumber AS NVARCHAR(20)) LIKE :search "
                " OR b.HotelName LIKE :search "
                " OR b.BookingStatus LIKE :search)"
                );
        }
        sql += QStringLiteral(" ORDER BY b.BookingID DESC");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!search.isEmpty()) {
            q.bindValue(QStringLiteral(":search"), QStringLiteral("%") + search + QStringLiteral("%"));
        }
        if (!executeAndBindModel(bookingModel, q, &err)) {
            loadErrors << tr("Bookings: %1").arg(err);
        }
    }

    // 8. Recent Bookings (latest 10, filtered by selectedHotelID)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT TOP 10 "
            "       b.BookingID AS [Booking ID], "
            "       b.GuestName AS [Guest], "
            "       b.RoomNumber AS [Room Number], "
            "       b.HotelName AS [Hotel], "
            "       b.CheckInDate AS [Check-In], "
            "       b.CheckOutDate AS [Check-Out], "
            "       b.BookingStatus AS [Status], "
            "       b.TotalAmount AS [Total Amount] "
            "FROM vw_BookingDetails b "
            "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber"
            );
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" WHERE r.HotelID = :hotelID");
        }
        sql += QStringLiteral(" ORDER BY b.BookingID DESC");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!executeAndBindModel(recentBookingModel, q, &err)) {
            loadErrors << tr("Recent Bookings: %1").arg(err);
        }
    }

    // 9. Services (global)
    {
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT ServiceID AS [Service ID], "
            "       ServiceName AS [Service Name], "
            "       Cost "
            "FROM Services "
            "ORDER BY ServiceID"
            ));
        if (!executeAndBindModel(serviceModel, q, &err)) {
            loadErrors << tr("Services: %1").arg(err);
        }
    }

    // 10. Booking Services (filtered by selectedHotelID via Bookings -> Rooms)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT bs.BookingServiceId AS [ID], "
            "       bs.BookingID AS [Booking ID], "
            "       g.FirstName + ' ' + g.LastName AS [Guest], "
            "       b.RoomNumber AS [Room Number], "
            "       s.ServiceName AS [Service], "
            "       bs.Quantity, "
            "       bs.Subtotal "
            "FROM Booking_Services bs "
            "INNER JOIN Bookings b ON bs.BookingID = b.BookingID "
            "INNER JOIN Guests g ON b.GuestID = g.GuestID "
            "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber "
            "INNER JOIN Services s ON bs.ServiceID = s.ServiceID"
            );
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" WHERE r.HotelID = :hotelID");
        }
        sql += QStringLiteral(" ORDER BY bs.BookingServiceId DESC");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!executeAndBindModel(bookingServiceModel, q, &err)) {
            loadErrors << tr("Booking Services: %1").arg(err);
        }
    }

    // 11. Payments (vw_PaymentDetails, filtered by selectedHotelID via Rooms)
    {
        QSqlQuery q;
        QString sql = QStringLiteral(
            "SELECT p.PaymentID AS [Payment ID], "
            "       p.BookingID AS [Booking ID], "
            "       p.GuestName AS [Guest], "
            "       p.RoomNumber AS [Room Number], "
            "       p.PaymentDate AS [Payment Date], "
            "       p.AmountPaid AS [Amount Paid], "
            "       p.PaymentMethod AS [Method], "
            "       p.TotalAmount AS [Booking Total], "
            "       p.BookingStatus AS [Booking Status] "
            "FROM vw_PaymentDetails p "
            "INNER JOIN Rooms r ON p.RoomNumber = r.RoomNumber"
            );
        if (selectedHotelID > 0) {
            sql += QStringLiteral(" WHERE r.HotelID = :hotelID");
        }
        sql += QStringLiteral(" ORDER BY p.PaymentID DESC");

        q.prepare(sql);
        if (selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!executeAndBindModel(paymentModel, q, &err)) {
            loadErrors << tr("Payments: %1").arg(err);
        }
    }

    if (!loadErrors.isEmpty()) {
        QMessageBox::warning(
            this,
            tr("Data Load Error"),
            tr("One or more tables failed to load:\n%1").arg(loadErrors.join(QStringLiteral("\n")))
            );
    }
}

void MainWindow::updateDashboardMetrics()
{
    if (!QSqlDatabase::database().isOpen()) {
        return;
    }

    QStringList metricErrors;

    auto runIntMetric = [&](const QString &sql, bool filterByHotel, const QString &labelName, QLabel *target) {
        QSqlQuery q;
        q.prepare(sql);
        if (filterByHotel && selectedHotelID > 0) {
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        }
        if (!q.exec() || !q.next()) {
            target->setText(QStringLiteral("--"));
            metricErrors << tr("%1: %2").arg(labelName, formatDatabaseError(q.lastError()));
            return;
        }
        target->setText(QString::number(q.value(0).toInt()));
    };

    // Total Hotels remains a global count
    runIntMetric(
        QStringLiteral("SELECT COUNT(*) FROM Hotel"),
        false,
        tr("Total Hotels"),
        ui->valTotalHotels
        );

    // Room counts
    if (selectedHotelID > 0) {
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE HotelID = :hotelID"),
            true,
            tr("Total Rooms"),
            ui->valTotalRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Available' AND HotelID = :hotelID"),
            true,
            tr("Available Rooms"),
            ui->valAvailableRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Occupied' AND HotelID = :hotelID"),
            true,
            tr("Occupied Rooms"),
            ui->valOccupiedRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Under Maintenance' AND HotelID = :hotelID"),
            true,
            tr("Maintenance Rooms"),
            ui->valMaintenanceRooms
            );
        runIntMetric(
            QStringLiteral(
                "SELECT COUNT(*) "
                "FROM Bookings b "
                "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber "
                "WHERE b.BookingStatus = 'Confirmed' "
                "  AND b.CheckInDate <= GETDATE() "
                "  AND b.CheckOutDate > GETDATE() "
                "  AND r.HotelID = :hotelID"
                ),
            true,
            tr("Active Bookings"),
            ui->valActiveBookings
            );
    } else {
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms"),
            false,
            tr("Total Rooms"),
            ui->valTotalRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Available'"),
            false,
            tr("Available Rooms"),
            ui->valAvailableRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Occupied'"),
            false,
            tr("Occupied Rooms"),
            ui->valOccupiedRooms
            );
        runIntMetric(
            QStringLiteral("SELECT COUNT(*) FROM Rooms WHERE Status = 'Under Maintenance'"),
            false,
            tr("Maintenance Rooms"),
            ui->valMaintenanceRooms
            );
        runIntMetric(
            QStringLiteral(
                "SELECT COUNT(*) "
                "FROM Bookings "
                "WHERE BookingStatus = 'Confirmed' "
                "  AND CheckInDate <= GETDATE() "
                "  AND CheckOutDate > GETDATE()"
                ),
            false,
            tr("Active Bookings"),
            ui->valActiveBookings
            );
    }

    // Total Revenue (all recorded payments, filtered by selectedHotelID)
    {
        QSqlQuery q;
        if (selectedHotelID > 0) {
            q.prepare(QStringLiteral(
                "SELECT ISNULL(SUM(p.AmountPaid), 0) "
                "FROM Payments p "
                "INNER JOIN Bookings b ON p.BookingID = b.BookingID "
                "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber "
                "WHERE r.HotelID = :hotelID"
                ));
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        } else {
            q.prepare(QStringLiteral("SELECT ISNULL(SUM(AmountPaid), 0) FROM Payments"));
        }

        if (!q.exec() || !q.next()) {
            ui->valTotalRevenue->setText(QStringLiteral("--"));
            metricErrors << tr("Total Revenue: %1").arg(formatDatabaseError(q.lastError()));
        } else {
            const double totalRevenue = q.value(0).toDouble();
            ui->valTotalRevenue->setText(QString::number(totalRevenue, 'f', 2));
        }
    }
    // Today's Revenue (payments recorded on the current date)
    {
        QSqlQuery q;
        if (selectedHotelID > 0) {
            q.prepare(QStringLiteral(
                "SELECT ISNULL(SUM(p.AmountPaid), 0) "
                "FROM Payments p "
                "INNER JOIN Bookings b ON p.BookingID = b.BookingID "
                "INNER JOIN Rooms r ON b.RoomNumber = r.RoomNumber "
                "WHERE CAST(p.PaymentDate AS DATE) = CAST(GETDATE() AS DATE) "
                "  AND r.HotelID = :hotelID"
                ));
            q.bindValue(QStringLiteral(":hotelID"), selectedHotelID);
        } else {
            q.prepare(QStringLiteral(
                "SELECT ISNULL(SUM(AmountPaid), 0) "
                "FROM Payments "
                "WHERE CAST(PaymentDate AS DATE) = CAST(GETDATE() AS DATE)"
                ));
        }

        if (!q.exec() || !q.next()) {
            ui->valTodayRevenue->setText(QStringLiteral("--"));
            metricErrors << tr("Today's Revenue: %1").arg(formatDatabaseError(q.lastError()));
        } else {
            const double revenue = q.value(0).toDouble();
            ui->valTodayRevenue->setText(QString::number(revenue, 'f', 2));
        }
    }

    if (!metricErrors.isEmpty()) {
        QMessageBox::warning(
            this,
            tr("Dashboard Metric Error"),
            tr("Failed to calculate one or more dashboard metrics:\n%1").arg(metricErrors.join(QStringLiteral("\n")))
            );
    }
}

void MainWindow::editRecordForTable(QTableView *table)
{
    if (!table || !table->selectionModel() || !table->selectionModel()->hasSelection()) {
        return;
    }

    const int row = table->selectionModel()->currentIndex().row();
    if (row < 0) {
        return;
    }

    const QAbstractItemModel *model = table->model();
    if (!model) {
        return;
    }

    const QVariant pk = model->data(model->index(row, 0));
    if (!pk.isValid()) {
        return;
    }

    if (table == ui->tableStaff) {
        const int staffID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT StaffID, FirstName, LastName, HotelID, Role, Email, Username "
            "FROM Staff WHERE StaffID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), staffID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        StaffDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            q.value(2).toString(),
            q.value(3).toInt(),
            q.value(4).toString(),
            q.value(5).toString(),
            q.value(6).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableHotels) {
        const int hotelID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT HotelID, HotelName, Address, City, Phone, Email "
            "FROM Hotel WHERE HotelID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), hotelID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        HotelDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            q.value(2).toString(),
            q.value(3).toString(),
            q.value(4).toString(),
            q.value(5).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadHotelFilter();
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableRooms) {
        const QString roomNumber = pk.toString().trimmed();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT RoomNumber, FloorNumber, HotelID, TypeID, Status "
            "FROM Rooms WHERE RoomNumber = :roomNumber"
            ));
        q.bindValue(QStringLiteral(":roomNumber"), roomNumber);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        RoomDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toString(),
            q.value(1).toString(),
            q.value(2).toInt(),
            q.value(3).toInt(),
            q.value(4).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableRoomTypes) {
        const int typeID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT TypeID, TypeName, BasePrice, Capacity "
            "FROM Room_Types WHERE TypeID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), typeID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        RoomTypeDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            QString::number(q.value(2).toDouble(), 'f', 2),
            q.value(3).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableMaintenance) {
        const int maintenanceID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT m.MaintenanceID, r.HotelID, m.RoomNumber, m.IssueDescription, m.StartDate, m.Status "
            "FROM Maintenance m "
            "INNER JOIN Rooms r ON m.RoomNumber = r.RoomNumber "
            "WHERE m.MaintenanceID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), maintenanceID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        MaintenanceDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toInt(),
            q.value(2).toInt(),
            q.value(3).toString(),
            formatSqlDateForDialog(q.value(4)),
            q.value(5).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableGuests) {
        const int guestID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT GuestID, FirstName, LastName, Email, Phone, CNIC_Passport "
            "FROM Guests WHERE GuestID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), guestID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        GuestDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            q.value(2).toString(),
            q.value(3).toString(),
            q.value(4).toString(),
            q.value(5).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableBookings) {
        const int bookingID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT BookingID, GuestID, RoomNumber, StaffID, CheckInDate, CheckOutDate "
            "FROM Bookings WHERE BookingID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), bookingID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        const int staffID = q.value(3).isNull() ? 0 : q.value(3).toInt();

        BookingDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toInt(),
            q.value(2).toInt(),
            staffID,
            formatSqlDateForDialog(q.value(4)),
            formatSqlDateForDialog(q.value(5))
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableServices) {
        const int serviceID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT ServiceID, ServiceName, Cost "
            "FROM Services WHERE ServiceID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), serviceID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        ServiceDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            QString::number(q.value(2).toDouble(), 'f', 2)
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableServices_4) {
        const int bookingServiceID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT bs.BookingServiceId, "
            "       'Booking #' + CAST(b.BookingID AS VARCHAR(20)) + ' - ' + g.FirstName + ' ' + g.LastName, "
            "       s.ServiceName, "
            "       bs.Quantity "
            "FROM Booking_Services bs "
            "INNER JOIN Bookings b ON bs.BookingID = b.BookingID "
            "INNER JOIN Guests g ON b.GuestID = g.GuestID "
            "INNER JOIN Services s ON bs.ServiceID = s.ServiceID "
            "WHERE bs.BookingServiceId = :id"
            ));
        q.bindValue(QStringLiteral(":id"), bookingServiceID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        // Note: Verify BookingServiceDialog::setEditMode() matches combo-box item text/data for booking and service.
        BookingServiceDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toString(),
            q.value(2).toString(),
            q.value(3).toInt()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    } else if (table == ui->tableServices_5) {
        const int paymentID = pk.toInt();
        QSqlQuery q;
        q.prepare(QStringLiteral(
            "SELECT PaymentID, BookingID, PaymentDate, AmountPaid, PaymentMethod "
            "FROM Payments WHERE PaymentID = :id"
            ));
        q.bindValue(QStringLiteral(":id"), paymentID);
        if (!q.exec() || !q.next()) {
            QMessageBox::warning(this, tr("Edit Error"), formatDatabaseError(q.lastError()));
            return;
        }

        PaymentDialog dialog(this);
        dialog.setEditMode(
            q.value(0).toInt(),
            q.value(1).toInt(),
            formatSqlDateForDialog(q.value(2)),
            QString::number(q.value(3).toDouble(), 'f', 2),
            q.value(4).toString()
            );
        if (dialog.exec() == QDialog::Accepted) {
            loadAllTables();
            updateDashboardMetrics();
        }
    }
}

void MainWindow::deleteRecordForTable(QTableView *table)
{
    if (!table || !table->selectionModel() || !table->selectionModel()->hasSelection()) {
        return;
    }

    const int row = table->selectionModel()->currentIndex().row();
    if (row < 0) {
        return;
    }

    const QAbstractItemModel *model = table->model();
    if (!model) {
        return;
    }

    const QVariant pk = model->data(model->index(row, 0));
    if (!pk.isValid()) {
        return;
    }

    QString entityLabel;
    QString procSql;
    QString paramName;
    bool isHotelDelete = false;

    if (table == ui->tableStaff) {
        entityLabel = tr("staff member");
        procSql = QStringLiteral("EXEC sp_DeleteStaff @StaffID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableHotels) {
        entityLabel = tr("hotel");
        procSql = QStringLiteral("EXEC sp_DeleteHotel @HotelID = :id");
        paramName = QStringLiteral(":id");
        isHotelDelete = true;
    } else if (table == ui->tableRooms) {
        entityLabel = tr("room");
        procSql = QStringLiteral("EXEC sp_DeleteRoom @RoomNumber = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableRoomTypes) {
        entityLabel = tr("room type");
        procSql = QStringLiteral("EXEC sp_DeleteRoomType @TypeID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableMaintenance) {
        entityLabel = tr("maintenance record");
        procSql = QStringLiteral("EXEC sp_DeleteMaintenance @MaintenanceID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableGuests) {
        entityLabel = tr("guest");
        procSql = QStringLiteral("EXEC sp_DeleteGuest @GuestID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableBookings) {
        entityLabel = tr("booking");
        procSql = QStringLiteral("EXEC sp_DeleteBooking @BookingID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableServices) {
        entityLabel = tr("service");
        procSql = QStringLiteral("EXEC sp_DeleteService @ServiceID = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableServices_4) {
        entityLabel = tr("booking service");
        procSql = QStringLiteral("EXEC sp_DeleteBookingService @BookingServiceId = :id");
        paramName = QStringLiteral(":id");
    } else if (table == ui->tableServices_5) {
        entityLabel = tr("payment");
        procSql = QStringLiteral("EXEC sp_DeletePayment @PaymentID = :id");
        paramName = QStringLiteral(":id");
    } else {
        return;
    }

    const QMessageBox::StandardButton reply = QMessageBox::question(
        this,
        tr("Confirm Deletion"),
        tr("Are you sure you want to delete this %1 (ID: %2)?").arg(entityLabel, pk.toString()),
        QMessageBox::Yes | QMessageBox::No,
        QMessageBox::No
        );

    if (reply != QMessageBox::Yes) {
        return;
    }

    QSqlQuery q;
    q.prepare(procSql);
    q.bindValue(paramName, table == ui->tableRooms ? QVariant(pk.toString().trimmed()) : QVariant(pk.toInt()));

    if (!q.exec()) {
        QMessageBox::warning(
            this,
            tr("Delete Blocked"),
            tr("Could not delete this %1:\n%2").arg(entityLabel, formatDatabaseError(q.lastError()))
            );
        return;
    }

    if (isHotelDelete) {
        loadHotelFilter();
    }
    loadAllTables();
    updateDashboardMetrics();
}