
#include "staffdialog.h"
#include "ui_staffdialog.h"

#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

StaffDialog::StaffDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::StaffDialog)
{
    ui->setupUi(this);

    // Load hotels into the hotel combo box
    QSqlQuery hotelQuery(QSqlDatabase::database());

    hotelQuery.prepare(
        "SELECT HotelID, HotelName, City "
        "FROM dbo.Hotel "
        "ORDER BY HotelName, City"
        );

    if (!hotelQuery.exec())
    {
        QMessageBox::critical(
            this,
            "Database Error",
            hotelQuery.lastError().text()
            );
    }
    else
    {
        ui->cmbStaffHotel->clear();

        while (hotelQuery.next())
        {
            int id = hotelQuery.value(0).toInt();

            QString hotelName = hotelQuery.value(1).toString();
            QString city = hotelQuery.value(2).toString();

            ui->cmbStaffHotel->addItem(
                hotelName + " - " + city,
                id
                );
        }
    }

    // Save button
    connect(ui->btnSaveStaff, &QPushButton::clicked,
            this, [this]() {

                QString firstName =
                    ui->txtFirstName->text().trimmed();

                QString lastName =
                    ui->txtLastName->text().trimmed();

                QString role =
                    ui->txtStaffRole->text().trimmed();

                QString email =
                    ui->txtStaffEmail->text().trimmed();

                QString username =
                    ui->txtStaffUsername->text().trimmed();

                int hotelID =
                    ui->cmbStaffHotel->currentData().toInt();

                if (firstName.isEmpty() ||
                    lastName.isEmpty() ||
                    ui->cmbStaffHotel->currentIndex() < 0 ||
                    role.isEmpty() ||
                    email.isEmpty() ||
                    username.isEmpty())
                {
                    QMessageBox::warning(
                        this,
                        "Missing Information",
                        "Please fill in all fields."
                        );
                    return;
                }

                QSqlQuery query(QSqlDatabase::database());

                if (editMode)
                {
                    query.prepare(
                        "EXEC dbo.sp_UpdateStaff "
                        "@StaffID = ?, "
                        "@HotelID = ?, "
                        "@FirstName = ?, "
                        "@LastName = ?, "
                        "@Role = ?, "
                        "@Username = ?, "
                        "@Email = ?"
                        );

                    query.addBindValue(staffID);
                    query.addBindValue(hotelID);
                    query.addBindValue(firstName);
                    query.addBindValue(lastName);
                    query.addBindValue(role);
                    query.addBindValue(username);
                    query.addBindValue(email);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddStaff "
                        "@HotelID = ?, "
                        "@FirstName = ?, "
                        "@LastName = ?, "
                        "@Role = ?, "
                        "@Username = ?, "
                        "@Email = ?"
                        );

                    query.addBindValue(hotelID);
                    query.addBindValue(firstName);
                    query.addBindValue(lastName);
                    query.addBindValue(role);
                    query.addBindValue(username);
                    query.addBindValue(email);
                }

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
                        this,
                        "Success",
                        "Staff information updated successfully!"
                        );
                }
                else
                {
                    QMessageBox::information(
                        this,
                        "Success",
                        "Staff added successfully!"
                        );
                }

                accept();
            });

    // Cancel button
    connect(ui->btnCancelStaff, &QPushButton::clicked,
            this, &QDialog::reject);
}


// Edit function
void StaffDialog::setEditMode(int staffID,
                              const QString &firstName,
                              const QString &lastName,
                              int hotelID,
                              const QString &role,
                              const QString &email,
                              const QString &username)
{
    editMode = true;
    this->staffID = staffID;

    setWindowTitle("Edit Staff");
    ui->lblFormTitle->setText("Edit Staff");

    ui->txtFirstName->setText(firstName);
    ui->txtLastName->setText(lastName);
    ui->txtStaffRole->setText(role);
    ui->txtStaffEmail->setText(email);
    ui->txtStaffUsername->setText(username);

    int index = ui->cmbStaffHotel->findData(hotelID);

    if (index >= 0)
    {
        ui->cmbStaffHotel->setCurrentIndex(index);
    }
}


StaffDialog::~StaffDialog()
{
    delete ui;
}
