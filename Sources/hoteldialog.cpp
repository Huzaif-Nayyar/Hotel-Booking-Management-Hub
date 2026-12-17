
#include "hoteldialog.h"
#include "ui_hoteldialog.h"

#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

HotelDialog::HotelDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::HotelDialog)
{
    ui->setupUi(this);

    connect(ui->btnCancelHotel, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveHotel, &QPushButton::clicked, this, [this]() {

        QString hotelName = ui->txtHotelName->text().trimmed();
        QString address = ui->txtHotelAddress->text().trimmed();
        QString city = ui->cmbHotelCity->currentText().trimmed();
        QString phone = ui->txtHotelPhone->text().trimmed();
        QString email = ui->txtHotelEmail->text().trimmed();

        if (hotelName.isEmpty() ||
            address.isEmpty() ||
            city.isEmpty() ||
            phone.isEmpty() ||
            email.isEmpty())
        {
            QMessageBox::warning(this, "Missing Information",
                                 "Please fill in all fields.");
            return;
        }

        QSqlDatabase db = QSqlDatabase::database();
        QSqlQuery query(db);

        if (editMode)
        {
            query.prepare(
                "EXEC dbo.sp_UpdateHotel "
                "@HotelID = ?, "
                "@HotelName = ?, "
                "@Address = ?, "
                "@City = ?, "
                "@Phone = ?, "
                "@Email = ?, "
                "@StarRating = NULL"
                );

            query.addBindValue(hotelID);
        }
        else
        {
            query.prepare(
                "EXEC dbo.sp_AddHotel "
                "@HotelName = ?, "
                "@Address = ?, "
                "@City = ?, "
                "@Phone = ?, "
                "@Email = ?, "
                "@StarRating = NULL"
                );
        }

        query.addBindValue(hotelName);
        query.addBindValue(address);
        query.addBindValue(city);
        query.addBindValue(phone);
        query.addBindValue(email);

        if (!query.exec())
        {
            QMessageBox::critical(
                this,
                "Database Error",
                query.lastError().text()
                );
            return;
        }

        if (editMode)
        {
            QMessageBox::information(
                this, "Success",
                "Hotel information updated successfully!"
                );
        }
        else
        {
            QMessageBox::information(
                this, "Success",
                "Hotel added successfully!"
                );
        }

        accept();
    });
}

void HotelDialog::setEditMode(int hotelID,
                              const QString &hotelName,
                              const QString &address,
                              const QString &city,
                              const QString &phone,
                              const QString &email)
{
    editMode = true;
    this->hotelID = hotelID;

    setWindowTitle("Edit Hotel");
    ui->lblFormTitle->setText("Edit Hotel");

    ui->txtHotelName->setText(hotelName);
    ui->txtHotelAddress->setText(address);
    ui->cmbHotelCity->setCurrentText(city);
    ui->txtHotelPhone->setText(phone);
    ui->txtHotelEmail->setText(email);
}

HotelDialog::~HotelDialog()
{
    delete ui;
}
