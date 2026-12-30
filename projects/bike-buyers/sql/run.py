"""Read the workbook without rewriting its charts, PivotTables or slicers."""
from pathlib import Path
import duckdb
import pandas as pd

HERE = Path(__file__).resolve().parent
BOOK = HERE.parent / 'Bike_Buyers.xlsx'

def main():
    with pd.ExcelFile(BOOK, engine='openpyxl') as excel:
        raw = excel.parse('bike_buyers')
        worked = excel.parse('worked sheet')
    with duckdb.connect() as db:
        db.register('raw_sheet', raw)
        db.register('worked_sheet', worked)
        for path in sorted(HERE.glob('[0-9]*.sql')):
            print('\n', path.name)
            for query in db.extract_statements(path.read_text(encoding='utf-8')):
                db.execute(query)
                if query.type.name == 'SELECT':
                    print(db.fetchdf().to_string(index=False))

if __name__ == '__main__':
    main()
