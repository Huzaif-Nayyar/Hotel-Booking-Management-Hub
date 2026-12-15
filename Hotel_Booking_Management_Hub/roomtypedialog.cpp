
#include "roomtypedialog.h"
#include "ui_roomtypedialog.h"

#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>

RoomTypeDialog::RoomTypeDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::RoomTypeDialog)
{
    ui->setupUi(this);

    connect(ui->btnCancelRoomType, &QPushButton::clicked,
            this, &QDialog::reject);

    connect(ui->btnSaveRoomType, &QPushButton::clicked, this, [this]() {

        QString roomTypeName = ui->txtRoomTypeName->text().trimmed();
        QString priceText = ui->txtRoomPrice->text().trimmed();
        QString capacityText = ui->txtRoomCapacity->text().trimmed();

        if (roomTypeName.isEmpty() ||
            priceText.isEmpty() ||
            capacityText.isEmpty())
        {
            QMessageBox::warning(this, "Missing Information",
                                 "Please fill in all fields.");
            return;
        }

        bool priceOK;
        bool capacityOK;

        double price = priceText.toDouble(&priceOK);
        int capacity = capacityText.toInt(&capacityOK);

        if (!priceOK || price < 0)
        {
            QMessageBox::warning(this, "Invalid Price",
                                 "Please enter a valid price (0 or greater).");
            return;
        }

        if (!capacityOK || capacity < 1)
        {
            QMessageBox::warning(this, "Invalid Capacity",
                                 "Capacity must be at least 1.");
            return;
        }

        QSqlDatabase db = QSqlDatabase::database();
        QSqlQuery query(db);

        if (editMode)
        {
            query.prepare(
                "EXEC dbo.sp_UpdateRoomType "
                "@TypeID = ?, @TypeName = ?, "
                "@BasePrice = ?, @Capacity = ?, "
                "@Description = NULL"
                );

            query.addBindValue(typeID);
        }
        else
        {
            query.prepare(
                "EXEC dbo.sp_AddRoomType "
                "@TypeName = ?, @BasePrice = ?, "
                "@Capacity = ?, @Description = NULL"
                );
        }

        query.addBindValue(roomTypeName);
        query.addBindValue(price);
        query.addBindValue(capacity);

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
                "Room type updated successfully!"
                );
        }
        else
        {
            QMessageBox::information(
                this, "Success",
                "Room type added successfully!"
                );
        }

        accept();
    });
}

void RoomTypeDialog::setEditMode(int typeID,
                                 const QString &roomTypeName,
                                 const QString &price,
                                 const QString &capacity)
{
    editMode = true;
    this->typeID = typeID;

    setWindowTitle("Edit Room Type");
    ui->lblFormTitle->setText("Edit Room Type");

    ui->txtRoomTypeName->setText(roomTypeName);
    ui->txtRoomPrice->setText(price);
    ui->txtRoomCapacity->setText(capacity);
}

RoomTypeDialog::~RoomTypeDialog()
{
    delete ui;
}
