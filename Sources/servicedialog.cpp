
#include "servicedialog.h"
#include "ui_servicedialog.h"

#include <QMessageBox>
#include <QSqlQuery>
#include <QSqlError>
#include <QVariant>

ServiceDialog::ServiceDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::ServiceDialog)
{
    ui->setupUi(this);

    connect(ui->btnCancelService, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveService, &QPushButton::clicked, this, [this]() {

        QString serviceName = ui->txtServiceName->text().trimmed();
        QString priceText = ui->txtServicePrice->text().trimmed();

        if (serviceName.isEmpty() || priceText.isEmpty())
        {
            QMessageBox::warning(this, "Missing Information",
                                 "Please fill in all fields.");
            return;
        }

        bool priceValid;
        double price = priceText.toDouble(&priceValid);

        if (!priceValid || price < 0)
        {
            QMessageBox::warning(this, "Invalid Price",
                                 "Please enter a valid price (0 or greater).");
            return;
        }

        QSqlQuery query;

        if (editMode)
        {
            query.prepare(
                "EXEC dbo.sp_UpdateService "
                "@ServiceID = ?, "
                "@ServiceName = ?, "
                "@Cost = ?"
                );

            query.addBindValue(serviceID);
            query.addBindValue(serviceName);
            query.addBindValue(price);
        }
        else
        {
            query.prepare(
                "EXEC dbo.sp_AddService "
                "@ServiceName = ?, "
                "@Cost = ?"
                );

            query.addBindValue(serviceName);
            query.addBindValue(price);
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
                this, "Success",
                "Service information updated successfully!"
                );
        }
        else
        {
            QMessageBox::information(
                this, "Success",
                "New service added successfully!"
                );
        }

        accept();
    });
}

void ServiceDialog::setEditMode(int serviceID,
                                const QString &serviceName,
                                const QString &price)
{
    editMode = true;
    this->serviceID = serviceID;

    setWindowTitle("Edit Service");
    ui->lblFormTitle->setText("Edit Service");

    ui->txtServiceName->setText(serviceName);
    ui->txtServicePrice->setText(price);
}

ServiceDialog::~ServiceDialog()
{
    delete ui;
}
