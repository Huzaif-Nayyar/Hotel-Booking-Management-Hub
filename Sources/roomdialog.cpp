
#include "roomdialog.h"
#include "ui_roomdialog.h"

#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

RoomDialog::RoomDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::RoomDialog)
{
    ui->setupUi(this);

    QSqlDatabase db = QSqlDatabase::database();

    // Load hotels into combo box
    ui->cmbRoomHotel->clear();

    QSqlQuery hotelQuery(db);

    if (hotelQuery.exec(
            "SELECT HotelID, HotelName FROM dbo.Hotel ORDER BY HotelName"))
    {
        while (hotelQuery.next())
        {
            int hotelID = hotelQuery.value(0).toInt();
            QString hotelName = hotelQuery.value(1).toString();

            ui->cmbRoomHotel->addItem(hotelName, hotelID);
        }
    }
    else
    {
        QMessageBox::critical(this, "Database Error",
                              hotelQuery.lastError().text());
    }

    // Load room types into combo box
    ui->cmbRoomType->clear();

    QSqlQuery typeQuery(db);

    if (typeQuery.exec(
            "SELECT TypeID, TypeName FROM dbo.Room_Types ORDER BY TypeName"))
    {
        while (typeQuery.next())
        {
            int typeID = typeQuery.value(0).toInt();
            QString typeName = typeQuery.value(1).toString();

            ui->cmbRoomType->addItem(typeName, typeID);
        }
    }
    else
    {
        QMessageBox::critical(this, "Database Error",
                              typeQuery.lastError().text());
    }

    // Cancel button
    connect(ui->btnCancelRoom, &QPushButton::clicked,
            this, &QDialog::reject);

    // Save button
    connect(ui->btnSaveRoom, &QPushButton::clicked, this, [this]() {

        QString roomNumberText =
            ui->txtRoomNumber->text().trimmed();

        QString floorText =
            ui->txtRoomFloor->text().trimmed();

        int hotelID = ui->cmbRoomHotel->currentData().toInt();
        int typeID = ui->cmbRoomType->currentData().toInt();

        QString status =
            ui->cmbRoomStatus->currentText().trimmed();

        // Required field validation
        if (roomNumberText.isEmpty() ||
            floorText.isEmpty() ||
            ui->cmbRoomHotel->currentIndex() < 0 ||
            ui->cmbRoomType->currentIndex() < 0 ||
            status.isEmpty())
        {
            QMessageBox::warning(this, "Missing Information",
                                 "Please fill in all fields.");
            return;
        }

        // Convert room number and floor into integers
        bool roomNumberOK;
        bool floorOK;

        int roomNumber = roomNumberText.toInt(&roomNumberOK);
        int floorNumber = floorText.toInt(&floorOK);

        if (!roomNumberOK || roomNumber < 1)
        {
            QMessageBox::warning(this, "Invalid Room Number",
                                 "Room number must be a valid positive number.");
            return;
        }

        if (!floorOK || floorNumber < 0)
        {
            QMessageBox::warning(this, "Invalid Floor",
                                 "Floor number must be zero or greater.");
            return;
        }

        QSqlDatabase db = QSqlDatabase::database();
        QSqlQuery query(db);

        if (editMode)
        {
            query.prepare(
                "EXEC dbo.sp_UpdateRoom "
                "@RoomNumber = ?, "
                "@HotelID = ?, "
                "@TypeID = ?, "
                "@FloorNumber = ?, "
                "@Status = ?"
                );
        }
        else
        {
            query.prepare(
                "EXEC dbo.sp_AddRoom "
                "@RoomNumber = ?, "
                "@HotelID = ?, "
                "@TypeID = ?, "
                "@FloorNumber = ?, "
                "@Status = ?"
                );
        }

        query.addBindValue(roomNumber);
        query.addBindValue(hotelID);
        query.addBindValue(typeID);
        query.addBindValue(floorNumber);
        query.addBindValue(status);

        if (!query.exec())
        {
            QMessageBox::critical(this, "Database Error",
                                  query.lastError().text());
            return;
        }

        if (editMode)
        {
            QMessageBox::information(this, "Success",
                                     "Room information updated successfully!");
        }
        else
        {
            QMessageBox::information(this, "Success",
                                     "New room added successfully!");
        }

        accept();
    });
}


// Edit mode
void RoomDialog::setEditMode(const QString &roomNumber,
                             const QString &floorNumber,
                             int hotelID,
                             int typeID,
                             const QString &status)
{
    editMode = true;

    setWindowTitle("Edit Room");
    ui->lblFormTitle->setText("Edit Room");

    ui->txtRoomNumber->setText(roomNumber);
    ui->txtRoomFloor->setText(floorNumber);

    // Select hotel using its database ID
    ui->cmbRoomHotel->setCurrentIndex(
        ui->cmbRoomHotel->findData(hotelID));

    // Select room type using its database ID
    ui->cmbRoomType->setCurrentIndex(
        ui->cmbRoomType->findData(typeID));

    ui->cmbRoomStatus->setCurrentText(status);

    // Room number is the primary key, so it should not change
    ui->txtRoomNumber->setReadOnly(true);
}


RoomDialog::~RoomDialog()
{
    delete ui;
}
