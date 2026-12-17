
#include "bookingdialog.h"
#include "ui_bookingdialog.h"

#include <QMessageBox>
#include <QDate>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>
#include <QVariant>

BookingDialog::BookingDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::BookingDialog)
{
    ui->setupUi(this);

    QSqlDatabase db = QSqlDatabase::database();

    // Load Guests
    QSqlQuery guestQuery(db);

    guestQuery.prepare(
        "SELECT GuestID, FirstName, LastName "
        "FROM dbo.Guests ORDER BY FirstName, LastName"
        );

    if (guestQuery.exec())
    {
        while (guestQuery.next())
        {
            int id = guestQuery.value(0).toInt();

            QString name =
                guestQuery.value(1).toString() + " " +
                guestQuery.value(2).toString();

            ui->cmbBookingGuest->addItem(name, id);
        }
    }
    else
    {
        QMessageBox::critical(
            this, "Database Error",
            guestQuery.lastError().text()
            );
    }

    // Load Rooms
    QSqlQuery roomQuery(db);

    roomQuery.prepare(
        "SELECT r.RoomNumber, h.HotelName "
        "FROM dbo.Rooms r "
        "INNER JOIN dbo.Hotel h ON r.HotelID = h.HotelID "
        "ORDER BY h.HotelName, r.RoomNumber"
        );

    if (roomQuery.exec())
    {
        while (roomQuery.next())
        {
            int roomNumber = roomQuery.value(0).toInt();
            QString hotelName = roomQuery.value(1).toString();

            QString label =
                "Room " + QString::number(roomNumber) +
                " - " + hotelName;

            ui->cmbBookingRoom->addItem(label, roomNumber);
        }
    }
    else
    {
        QMessageBox::critical(
            this, "Database Error",
            roomQuery.lastError().text()
            );
    }

    // Staff is optional
    ui->cmbBookingStaff->addItem(
        "No Staff Assigned", QVariant()
        );

    // Load Staff
    QSqlQuery staffQuery(db);

    staffQuery.prepare(
        "SELECT StaffID, FirstName, LastName "
        "FROM dbo.Staff ORDER BY FirstName, LastName"
        );

    if (staffQuery.exec())
    {
        while (staffQuery.next())
        {
            int id = staffQuery.value(0).toInt();

            QString name =
                staffQuery.value(1).toString() + " " +
                staffQuery.value(2).toString();

            ui->cmbBookingStaff->addItem(name, id);
        }
    }
    else
    {
        QMessageBox::critical(
            this, "Database Error",
            staffQuery.lastError().text()
            );
    }

    // Cancel button
    connect(ui->btnCancelBooking, &QPushButton::clicked,
            this, &QDialog::reject);

    // Save button
    connect(ui->btnSaveBooking, &QPushButton::clicked,
            this, [this]()
            {
                int guestID =
                    ui->cmbBookingGuest->currentData().toInt();

                int roomNumber =
                    ui->cmbBookingRoom->currentData().toInt();

                int staffID =
                    ui->cmbBookingStaff->currentData().toInt();

                QDate checkIn =
                    ui->dateCheckIn->date();

                QDate checkOut =
                    ui->dateCheckOut->date();

                if (guestID <= 0 || roomNumber <= 0)
                {
                    QMessageBox::warning(
                        this, "Missing Information",
                        "Please select a guest and room."
                        );
                    return;
                }

                if (checkOut <= checkIn)
                {
                    QMessageBox::warning(
                        this, "Invalid Dates",
                        "Check-out date must be after check-in date."
                        );
                    return;
                }

                QSqlDatabase db = QSqlDatabase::database();
                QSqlQuery query(db);

                // Optional StaffID: bind SQL NULL if no staff selected
                QVariant staffValue;

                if (staffID > 0)
                    staffValue = staffID;

                if (editMode)
                {
                    query.prepare(
                        "EXEC dbo.sp_UpdateBooking "
                        "@BookingID = ?, "
                        "@GuestID = ?, "
                        "@RoomNumber = ?, "
                        "@CheckInDate = ?, "
                        "@CheckOutDate = ?, "
                        "@BookingStatus = ?, "
                        "@StaffID = ?"
                        );

                    query.addBindValue(bookingID);
                    query.addBindValue(guestID);
                    query.addBindValue(roomNumber);
                    query.addBindValue(checkIn);
                    query.addBindValue(checkOut);
                    query.addBindValue(bookingStatus);
                    query.addBindValue(staffValue);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddBooking "
                        "@GuestID = ?, "
                        "@RoomNumber = ?, "
                        "@CheckInDate = ?, "
                        "@CheckOutDate = ?, "
                        "@BookingStatus = ?, "
                        "@StaffID = ?"
                        );

                    query.addBindValue(guestID);
                    query.addBindValue(roomNumber);
                    query.addBindValue(checkIn);
                    query.addBindValue(checkOut);
                    query.addBindValue("Confirmed");
                    query.addBindValue(staffValue);
                }

                if (!query.exec())
                {
                    QMessageBox::critical(
                        this, "Database Error",
                        query.lastError().text()
                        );
                    return;
                }

                if (editMode)
                {
                    QMessageBox::information(
                        this, "Success",
                        "Booking updated successfully!"
                        );
                }
                else
                {
                    QMessageBox::information(
                        this, "Success",
                        "Booking added successfully!"
                        );
                }

                accept();
            });
}

void BookingDialog::setEditMode(
    int bookingID,
    int guestID,
    int roomNumber,
    int staffID,
    const QString &checkIn,
    const QString &checkOut)
{
    editMode = true;
    this->bookingID = bookingID;

    setWindowTitle("Edit Booking");
    ui->lblFormTitle->setText("Edit Booking");

    // Retrieve existing booking status
    QSqlQuery statusQuery(QSqlDatabase::database());

    statusQuery.prepare(
        "SELECT BookingStatus FROM dbo.Bookings "
        "WHERE BookingID = ?"
        );

    statusQuery.addBindValue(bookingID);

    if (statusQuery.exec() && statusQuery.next())
    {
        bookingStatus = statusQuery.value(0).toString();
    }
    else
    {
        QMessageBox::critical(
            this, "Database Error",
            statusQuery.lastError().text()
            );
        return;
    }

    // Select Guest
    int guestIndex =
        ui->cmbBookingGuest->findData(guestID);

    ui->cmbBookingGuest->setCurrentIndex(guestIndex);

    // Select Room
    int roomIndex =
        ui->cmbBookingRoom->findData(roomNumber);

    ui->cmbBookingRoom->setCurrentIndex(roomIndex);

    // Select Staff
    if (staffID > 0)
    {
        int staffIndex =
            ui->cmbBookingStaff->findData(staffID);

        ui->cmbBookingStaff->setCurrentIndex(staffIndex);
    }
    else
    {
        ui->cmbBookingStaff->setCurrentIndex(0);
    }

    // Set Dates
    QDate checkInDate =
        QDate::fromString(checkIn, "dd-MM-yyyy");

    QDate checkOutDate =
        QDate::fromString(checkOut, "dd-MM-yyyy");

    if (checkInDate.isValid())
        ui->dateCheckIn->setDate(checkInDate);

    if (checkOutDate.isValid())
        ui->dateCheckOut->setDate(checkOutDate);
}

BookingDialog::~BookingDialog()
{
    delete ui;
}
