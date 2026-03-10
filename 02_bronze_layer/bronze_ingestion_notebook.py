# NOTE:
# This script was executed in a Fabric Notebook to load raw CSV files into Bronze tables.
# It is included here for documentation and reproducibility.

files_to_load = [
    ("Files/CRMCustomers.csv", "em_customers"),
    ("Files/Offers.csv", "em_offers"),
    ("Files/Venues.csv", "em_venues"),
    ("Files/TicketSales.csv", "em_ticket_sales"),
    ("Files/ConferenceEvents.csv", "em_conference_events"),
    ("Files/LVAttendanceRecords.csv", "lv_attendance_records"),
    ("Files/LVAttendees_mapping.csv", "lv_attendees_mapping"),
    ("Files/LVRooms.csv", "lv_rooms"),
    ("Files/LVSchedule.csv", "lv_schedule"),
    ("Files/LVSpeakers.csv", "lv_speakers"),
    ("Files/STOCKCheck_Ins.csv", "stock_check_ins"),
    ("Files/STOCKSessions.csv", "stock_sessions"),
] 

for file_path, table_name in files_to_load: 
    df = spark.read.format("csv").option("header", "true").option("inferSchema", "true").load(file_path)
    df.write.mode("overwrite").saveAsTable(table_name)