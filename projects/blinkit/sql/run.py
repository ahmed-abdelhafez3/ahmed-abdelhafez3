"""Extract only analytical columns from the restored report, then run DuckDB SQL."""
from pathlib import Path
import argparse
import duckdb
from pbixray import PBIXRay

HERE = Path(__file__).resolve().parent
fields = {
    "customers": "customer_id area customer_segment",
    "products": "product_id product_name category",
    "orders": "order_id customer_id order_date order_total delivery_status payment_method",
    "order_items": "order_id product_id quantity unit_price total_price",
    "delivery_performance": "order_id delivery_status delivery_time_minutes distance_km",
    "customer_feedback": "order_id rating",
    "marketing_performance": "campaign_id campaign_name date channel impressions clicks conversions spend revenue_generated roas",
    "inventory": "product_id date stock_received damaged_stock",
}

def extract(db, path):
    model = PBIXRay(str(path))
    for name, names in fields.items():
        frame = model.get_table(name)[names.split()]
        db.register('source_frame', frame)
        db.execute(f'CREATE TEMP TABLE raw_{name} AS SELECT * FROM source_frame')
        db.unregister('source_frame')

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("report", nargs="?", type=Path, default=HERE.parent / "Blinkit_Complete.pbix")
    parser.add_argument("--order", type=int, default=194880010)
    args = parser.parse_args()
    with duckdb.connect() as db:
        extract(db, args.report)
        if not db.execute("SELECT 1 FROM raw_orders WHERE order_id = ?", [args.order]).fetchone():
            parser.error("Order ID absent from this report")
        db.execute("SET VARIABLE selected_order = ?", [args.order])
        for script in sorted(HERE.glob("[0-9]*.sql")):
            for query in db.extract_statements(script.read_text(encoding="utf8")):
                db.execute(query)
                if query.type.name == "SELECT":
                    print(db.fetchdf().to_string(index=False))
