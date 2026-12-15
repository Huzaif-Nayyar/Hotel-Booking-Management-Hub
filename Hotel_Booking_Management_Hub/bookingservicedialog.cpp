
#include "bookingservicedialog.h"
#include "ui_bookingservicedialog.h"

#include <QMessageBox>
#include <QSqlQuery>
#include <QSqlError>
#include <QVariant>

BookingServiceDialog::BookingServiceDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::BookingServiceDialog)
{
    ui->setupUi(this);

    // Load bookings
    QSqlQuery bookingQuery;

    bookingQuery.prepare(
        "SELECT b.BookingID, "
        "'Booking #' + CAST(b.BookingID AS VARCHAR(20)) "
        "+ ' - ' + g.FirstName + ' ' + g.LastName AS BookingName "
        "FROM dbo.Bookings b "
        "JOIN dbo.Guests g ON b.GuestID = g.GuestID "
        "ORDER BY b.BookingID DESC"
        );

    if (!bookingQuery.exec())
    {
        QMessageBox::critical(this, "Database Error",
                              bookingQuery.lastError().text());
    }
    else
    {
        while (bookingQuery.next())
        {
            ui->cmbBookingServiceBooking->addItem(
                bookingQuery.value("BookingName").toString(),
                bookingQuery.value("BookingID")
                );
        }
    }

    // Load services
    QSqlQuery serviceQuery;

    serviceQuery.prepare(
        "SELECT ServiceID, ServiceName "
        "FROM dbo.Services "
        "ORDER BY ServiceName"
        );

    if (!serviceQuery.exec())
    {
        QMessageBox::critical(this, "Database Error",
                              serviceQuery.lastError().text());
    }
    else
    {
        while (serviceQuery.next())
        {
            ui->cmbBookingServiceService->addItem(
                serviceQuery.value("ServiceName").toString(),
                serviceQuery.value("ServiceID")
                );
        }
    }

    connect(ui->btnCancelBookingService, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveBookingService, &QPushButton::clicked,
            this, [this]() {

                int bookingID =
                    ui->cmbBookingServiceBooking->currentData().toInt();

                int serviceID =
                    ui->cmbBookingServiceService->currentData().toInt();

                int quantity = ui->spinServiceQuantity->value();

                if (ui->cmbBookingServiceBooking->currentIndex() < 0 ||
                    ui->cmbBookingServiceService->currentIndex() < 0)
                {
                    QMessageBox::warning(this, "Missing Information",
                                         "Please select a booking and service.");
                    return;
                }

                if (quantity < 1)
                {
                    QMessageBox::warning(this, "Invalid Quantity",
                                         "Quantity must be at least 1.");
                    return;
                }

                QSqlQuery query;

                if (editMode)
                {
                    query.prepare(
                        "EXEC dbo.sp_UpdateBookingService "
                        "@BookingServiceId = ?, "
                        "@BookingID = ?, "
                        "@ServiceID = ?, "
                        "@Quantity = ?"
                        );

                    query.addBindValue(bookingServiceID);
                    query.addBindValue(bookingID);
                    query.addBindValue(serviceID);
                    query.addBindValue(quantity);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddBookingService "
                        "@BookingID = ?, "
                        "@ServiceID = ?, "
                        "@Quantity = ?"
                        );

                    query.addBindValue(bookingID);
                    query.addBindValue(serviceID);
                    query.addBindValue(quantity);
                }

                if (!query.exec())
                {
                    QMessageBox::critical(this, "Database Error",
                                          query.lastError().text());
                    return;
                }

                QMessageBox::information(
                    this,
                    "Success",
                    editMode
                        ? "Booking service updated successfully!"
                        : "Service added to booking successfully!"
                    );

                accept();
            });
}

void BookingServiceDialog::setEditMode(int bookingServiceID,
                                       const QString &booking,
                                       const QString &service,
                                       int quantity)
{
    editMode = true;
    this->bookingServiceID = bookingServiceID;

    setWindowTitle("Edit Booking Service");
    ui->lblFormTitle->setText("Edit Booking Service");

    int bookingIndex = ui->cmbBookingServiceBooking->findText(booking);
    if (bookingIndex < 0) {
        bookingIndex = ui->cmbBookingServiceBooking->findData(booking.toInt());
    }
    if (bookingIndex >= 0) {
        ui->cmbBookingServiceBooking->setCurrentIndex(bookingIndex);
    }

    int serviceIndex = ui->cmbBookingServiceService->findText(service);
    if (serviceIndex >= 0) {
        ui->cmbBookingServiceService->setCurrentIndex(serviceIndex);
    }

    ui->spinServiceQuantity->setValue(quantity);
}

BookingServiceDialog::~BookingServiceDialog()
{
    delete ui;
}
