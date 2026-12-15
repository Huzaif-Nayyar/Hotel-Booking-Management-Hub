
#include "paymentdialog.h"
#include "ui_paymentdialog.h"

#include <QMessageBox>
#include <QDate>
#include <QSqlQuery>
#include <QSqlError>
#include <QVariant>

PaymentDialog::PaymentDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::PaymentDialog)
{
    ui->setupUi(this);
    if (ui->cmbPaymentMethod->count() == 0) {
        ui->cmbPaymentMethod->addItems({"Cash", "Card", "Online", "Bank Transfer"});
    }

    // Load bookings into dropdown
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
            ui->cmbPaymentBooking->addItem(
                bookingQuery.value("BookingName").toString(),
                bookingQuery.value("BookingID")
                );
        }
    }

    connect(ui->btnCancelPayment, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSavePayment, &QPushButton::clicked,
            this, [this]() {

                int bookingID =
                    ui->cmbPaymentBooking->currentData().toInt();

                QString amountText =
                    ui->txtPaymentAmount->text().trimmed();

                QString method =
                    ui->cmbPaymentMethod->currentText().trimmed();

                QDate paymentDate = ui->datePayment->date();

                if (ui->cmbPaymentBooking->currentIndex() < 0 ||
                    amountText.isEmpty() || method.isEmpty())
                {
                    QMessageBox::warning(this, "Missing Information",
                                         "Please fill in all fields.");
                    return;
                }

                bool amountValid;
                double amount = amountText.toDouble(&amountValid);

                if (!amountValid || amount <= 0)
                {
                    QMessageBox::warning(
                        this, "Invalid Amount",
                        "Please enter a valid amount greater than zero."
                        );
                    return;
                }

                QSqlQuery query;

                if (editMode)
                {
                    query.prepare(
                        "EXEC dbo.sp_UpdatePayment "
                        "@PaymentID = ?, "
                        "@BookingID = ?, "
                        "@PaymentDate = ?, "
                        "@AmountPaid = ?, "
                        "@PaymentMethod = ?"
                        );

                    query.addBindValue(paymentID);
                    query.addBindValue(bookingID);
                    query.addBindValue(paymentDate);
                    query.addBindValue(amount);
                    query.addBindValue(method);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddPayment "
                        "@BookingID = ?, "
                        "@PaymentDate = ?, "
                        "@AmountPaid = ?, "
                        "@PaymentMethod = ?"
                        );

                    query.addBindValue(bookingID);
                    query.addBindValue(paymentDate);
                    query.addBindValue(amount);
                    query.addBindValue(method);
                }

                if (!query.exec())
                {
                    QMessageBox::critical(
                        this, "Database Error",
                        query.lastError().text()
                        );
                    return;
                }

                QMessageBox::information(
                    this,
                    "Success",
                    editMode
                        ? "Payment updated successfully!"
                        : "Payment added successfully!"
                    );

                accept();
            });
}

void PaymentDialog::setEditMode(int paymentID,
                                int bookingID,
                                const QString &date,
                                const QString &amount,
                                const QString &method)
{
    editMode = true;
    this->paymentID = paymentID;

    setWindowTitle("Edit Payment");
    ui->lblFormTitle->setText("Edit Payment");

    int index = ui->cmbPaymentBooking->findData(bookingID);

    if (index >= 0)
        ui->cmbPaymentBooking->setCurrentIndex(index);

    ui->datePayment->setDate(
        QDate::fromString(date, "dd-MM-yyyy")
        );

    ui->txtPaymentAmount->setText(amount);
    ui->cmbPaymentMethod->setCurrentText(method);
}

PaymentDialog::~PaymentDialog()
{
    delete ui;
}
