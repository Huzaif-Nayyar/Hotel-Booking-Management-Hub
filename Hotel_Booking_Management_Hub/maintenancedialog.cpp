
#include "maintenancedialog.h"
#include "ui_maintenancedialog.h"

#include <QMessageBox>
#include <QDate>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

MaintenanceDialog::MaintenanceDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::MaintenanceDialog)
{
    ui->setupUi(this);
    if (ui->cmbMaintenanceStatus->count() == 0) {
        ui->cmbMaintenanceStatus->addItems({"Pending", "In Progress", "Completed"});
    }

    // Load hotels
    QSqlQuery hotelQuery(QSqlDatabase::database());

    hotelQuery.prepare(
        "SELECT HotelID, HotelName "
        "FROM dbo.Hotel ORDER BY HotelName"
        );

    if (hotelQuery.exec())
    {
        while (hotelQuery.next())
        {
            int hotelID = hotelQuery.value(0).toInt();
            QString hotelName = hotelQuery.value(1).toString();

            ui->cmbMaintenanceHotel->addItem(hotelName, hotelID);
        }
    }
    else
    {
        QMessageBox::critical(
            this, "Database Error",
            hotelQuery.lastError().text()
            );
    }

    // Load rooms according to selected hotel
    auto loadRooms = [this](int hotelID)
    {
        ui->cmbMaintenanceRoom->clear();

        if (hotelID <= 0)
            return;

        QSqlQuery roomQuery(QSqlDatabase::database());

        roomQuery.prepare(
            "SELECT RoomNumber FROM dbo.Rooms "
            "WHERE HotelID = ? ORDER BY RoomNumber"
            );

        roomQuery.addBindValue(hotelID);

        if (roomQuery.exec())
        {
            while (roomQuery.next())
            {
                int roomNumber = roomQuery.value(0).toInt();

                ui->cmbMaintenanceRoom->addItem(
                    QString::number(roomNumber),
                    roomNumber
                    );
            }
        }
        else
        {
            QMessageBox::critical(
                this, "Database Error",
                roomQuery.lastError().text()
                );
        }
    };

    connect(ui->cmbMaintenanceHotel,
            qOverload<int>(&QComboBox::currentIndexChanged),
            this,
            [this, loadRooms](int index)
            {
                if (index >= 0)
                {
                    int hotelID =
                        ui->cmbMaintenanceHotel->currentData().toInt();

                    loadRooms(hotelID);
                }
                else
                {
                    ui->cmbMaintenanceRoom->clear();
                }
            });

    // Load rooms for initially selected hotel
    if (ui->cmbMaintenanceHotel->currentIndex() >= 0)
    {
        loadRooms(
            ui->cmbMaintenanceHotel->currentData().toInt()
            );
    }

    // Button connections
    connect(ui->btnCancelMaintenance, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveMaintenance, &QPushButton::clicked,
            this, [this]()
            {
                int hotelID =
                    ui->cmbMaintenanceHotel->currentData().toInt();

                int roomNumber =
                    ui->cmbMaintenanceRoom->currentData().toInt();

                QString description =
                    ui->txtMaintenanceDescription->toPlainText().trimmed();

                QString status =
                    ui->cmbMaintenanceStatus->currentText().trimmed();

                QDate startDate =
                    ui->dateMaintenance->date();

                if (hotelID <= 0 || roomNumber <= 0 ||
                    description.isEmpty() || status.isEmpty())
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
                        "EXEC dbo.sp_UpdateMaintenance "
                        "@MaintenanceID = ?, "
                        "@RoomNumber = ?, "
                        "@StaffID = NULL, "
                        "@IssueDescription = ?, "
                        "@StartDate = ?, "
                        "@EndDate = NULL, "
                        "@Status = ?"
                        );

                    query.addBindValue(maintenanceID);
                    query.addBindValue(roomNumber);
                    query.addBindValue(description);
                    query.addBindValue(startDate);
                    query.addBindValue(status);
                }
                else
                {
                    query.prepare(
                        "EXEC dbo.sp_AddMaintenance "
                        "@RoomNumber = ?, "
                        "@StaffID = NULL, "
                        "@IssueDescription = ?, "
                        "@StartDate = ?, "
                        "@EndDate = NULL, "
                        "@Status = ?"
                        );

                    query.addBindValue(roomNumber);
                    query.addBindValue(description);
                    query.addBindValue(startDate);
                    query.addBindValue(status);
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
                        "Maintenance information updated successfully!"
                        );
                }
                else
                {
                    QMessageBox::information(
                        this, "Success",
                        "Maintenance record added successfully!"
                        );
                }

                accept();
            });
}

void MaintenanceDialog::setEditMode(
    int maintenanceID,
    int hotelID,
    int roomNumber,
    const QString &description,
    const QString &date,
    const QString &status)
{
    editMode = true;
    this->maintenanceID = maintenanceID;

    setWindowTitle("Edit Maintenance");
    ui->lblFormTitle->setText("Edit Maintenance");

    // Select hotel
    int hotelIndex =
        ui->cmbMaintenanceHotel->findData(hotelID);

    ui->cmbMaintenanceHotel->setCurrentIndex(hotelIndex);

    // Load rooms for selected hotel
    ui->cmbMaintenanceRoom->clear();

    QSqlQuery roomQuery(QSqlDatabase::database());

    roomQuery.prepare(
        "SELECT RoomNumber FROM dbo.Rooms "
        "WHERE HotelID = ? ORDER BY RoomNumber"
        );

    roomQuery.addBindValue(hotelID);

    if (roomQuery.exec())
    {
        while (roomQuery.next())
        {
            int number = roomQuery.value(0).toInt();

            ui->cmbMaintenanceRoom->addItem(
                QString::number(number), number
                );
        }
    }

    // Select room
    int roomIndex =
        ui->cmbMaintenanceRoom->findData(roomNumber);

    ui->cmbMaintenanceRoom->setCurrentIndex(roomIndex);

    ui->txtMaintenanceDescription->setPlainText(description);

    QDate maintenanceDate =
        QDate::fromString(date, "dd-MM-yyyy");

    if (maintenanceDate.isValid())
        ui->dateMaintenance->setDate(maintenanceDate);

    ui->cmbMaintenanceStatus->setCurrentText(status);
}

MaintenanceDialog::~MaintenanceDialog()
{
    delete ui;
}
