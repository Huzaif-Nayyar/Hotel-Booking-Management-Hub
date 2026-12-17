
#include "guestdialog.h"
#include "ui_guestdialog.h"

#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

GuestDialog::GuestDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::GuestDialog)
{
    ui->setupUi(this);

    connect(ui->btnCancelGuest, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveGuest, &QPushButton::clicked, this, [this]()
            {
                QString firstName =
                    ui->txtFirstName->text().trimmed();

                QString lastName =
                    ui->txtLastName->text().trimmed();

                QString email =
                    ui->txtGuestEmail->text().trimmed();

                QString phone =
                    ui->txtGuestPhone->text().trimmed();

                QString cnic =
                    ui->txtGuestCNIC->text().trimmed();

                // Required field validation
                if (firstName.isEmpty() ||
                    lastName.isEmpty() ||
                    email.isEmpty() ||
                    phone.isEmpty() ||
                    cnic.isEmpty())
                {
                    QMessageBox::warning(
                        this, "Missing Information",
                        "Please fill in all fields."
                        );
                    return;
                }

                QSqlDatabase db = QSqlDatabase::database();
                QSqlQuery query(db);

                if (editMode)
                {
                    query.prepare(
                        "EXEC dbo.sp_UpdateGuest "
                        "@GuestID = ?, "
                        "@FirstName = ?, "
                        "@LastName = ?, "
                        "@Email = ?, "
                        "@Phone = ?, "
                        "@CNIC_Passport = ?"
                        );

                    query.addBindValue(guestID);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddGuest "
                        "@FirstName = ?, "
                        "@LastName = ?, "
                        "@Email = ?, "
                        "@Phone = ?, "
                        "@CNIC_Passport = ?"
                        );
                }

                query.addBindValue(firstName);
                query.addBindValue(lastName);
                query.addBindValue(email);
                query.addBindValue(phone);
                query.addBindValue(cnic);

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
                        "Guest information updated successfully!"
                        );
                }
                else
                {
                    QMessageBox::information(
                        this, "Success",
                        "Guest added successfully!"
                        );
                }

                accept();
            });
}

void GuestDialog::setEditMode(
    int guestID,
    const QString &firstName,
    const QString &lastName,
    const QString &email,
    const QString &phone,
    const QString &cnic)
{
    editMode = true;
    this->guestID = guestID;

    setWindowTitle("Edit Guest");
    ui->lblFormTitle->setText("Edit Guest");

    ui->txtFirstName->setText(firstName);
    ui->txtLastName->setText(lastName);
    ui->txtGuestEmail->setText(email);
    ui->txtGuestPhone->setText(phone);
    ui->txtGuestCNIC->setText(cnic);
}

GuestDialog::~GuestDialog()
{
    delete ui;
}
