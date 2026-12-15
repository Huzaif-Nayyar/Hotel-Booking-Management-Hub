
#ifndef MAINWINDOW_H
#define MAINWINDOW_H

#include <QMainWindow>

QT_BEGIN_NAMESPACE
namespace Ui {
class MainWindow;
}
QT_END_NAMESPACE

class QSqlQueryModel;
class QTableView;

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    explicit MainWindow(QWidget *parent = nullptr);
    ~MainWindow() override;

private:
    Ui::MainWindow *ui;

    // Database connection
    bool connectToDatabase();

    // Load data
    void loadAllTables();
    void loadHotelFilter();

    // Dashboard
    void updateDashboardMetrics();

    // Edit and Delete
    void editRecordForTable(QTableView *table);
    void deleteRecordForTable(QTableView *table);

    // Selected hotel
    int selectedHotelID = 0;

    // Table models
    QSqlQueryModel *staffModel = nullptr;
    QSqlQueryModel *hotelModel = nullptr;
    QSqlQueryModel *roomModel = nullptr;
    QSqlQueryModel *roomTypeModel = nullptr;
    QSqlQueryModel *maintenanceModel = nullptr;
    QSqlQueryModel *guestModel = nullptr;
    QSqlQueryModel *bookingModel = nullptr;
    QSqlQueryModel *serviceModel = nullptr;
    QSqlQueryModel *bookingServiceModel = nullptr;
    QSqlQueryModel *paymentModel = nullptr;
    QSqlQueryModel *recentBookingModel = nullptr;
};

#endif // MAINWINDOW_H
