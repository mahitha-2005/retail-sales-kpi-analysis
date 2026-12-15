from pathlib import Path
import sqlite3
import csv

ROOT = Path(__file__).resolve().parent
OUT = ROOT / 'outputs'
OUT.mkdir(exist_ok=True)

def save(name, headers, rows):
    with (OUT / name).open('w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(headers)
        writer.writerows(rows)

def main():
    # Rebuild only the project's own generated database.
    db = OUT / 'retail.sqlite'
    if db.exists():
        db.unlink()
    with sqlite3.connect(db) as con:
        con.execute('PRAGMA foreign_keys=ON')
        con.executescript((ROOT/'schema.sql').read_text())
        con.commit()
        checks = []
        for sql, label in [("INSERT INTO sales VALUES(99,999,'2026-01-01','North',1,10)", 'Invalid foreign key'), ("INSERT INTO products VALUES(99,1,'Invalid',-1)", 'Negative price')]:
            try:
                con.execute(sql)
            except sqlite3.IntegrityError:
                con.rollback()
                checks.append(label + ': rejected (PASS)')
            else:
                con.rollback()
                raise AssertionError(label + ' was accepted')
        assert not con.execute('PRAGMA foreign_key_check').fetchall()
        for table in ('categories','products','sales'):
            count = con.execute(f'SELECT COUNT(*) FROM {table}').fetchone()[0]
            checks.append(f'{table}: {count} rows')
        (OUT/'stage1_integrity.txt').write_text('\n'.join(checks)+'\n')
        results = []
        for i, query in enumerate((ROOT/'queries.sql').read_text().split(';'),1):
            if not query.strip():
                continue
            cur = con.execute(query)
            headers = [c[0] for c in cur.description]
            rows = cur.fetchall()
            save(f'report_{i:02}.csv',headers,rows)
            results.append((query.strip().splitlines()[0].removeprefix('-- '),headers,rows))
        revenue, units, count, avg = results[2][2][0]
        assert sum(r[1] for r in results[3][2]) == revenue
        assert sum(r[2] for r in results[3][2]) == units
        assert sum(r[3] for r in results[3][2]) == count
        assert sum(r[1] for r in results[4][2]) == revenue
        assert sum(r[3] for r in results[5][2]) == revenue
        assert any(r[1]==0 for r in results[5][2])
        for sid, expected in [(1,120),(6,80),(12,1600)]:
            actual = con.execute('SELECT quantity*unit_price FROM sales WHERE sale_id=?',(sid,)).fetchone()[0]
            assert actual == expected
        lines = ['# Retail KPI report','', 'All data are fictional. Amounts are in INR. Reports cover all sales except the explicitly filtered detail report.','']
        for title, headers, rows in results:
            lines += ['## '+title,'','| '+' | '.join(headers)+' |','| '+' | '.join(['---']*len(headers))+' |']
            lines += ['| '+' | '.join(map(str,r))+' |' for r in rows]+['']
        lines += ['## Verification','',*['- '+c for c in checks],f'- Control totals: INR {revenue}, {units} units, {count} sale rows. Regional revenue, units and counts reconcile; category and product revenue also reconcile.','- Manual checks: sale 1 = 2 × 60 = 120; sale 6 = 4 × 20 = 80; sale 12 = 2 × 800 = 1600. All passed. ',f'- Average sale value = {revenue}/{count} = INR {avg:.2f}; denominator is sale rows, not units or customers.','- HAVING filters aggregated regional revenue after GROUP BY; WHERE filters individual rows before aggregation.','', '## Findings','']
        best=max(results[3][2],key=lambda r:r[1]); cat=max(results[4][2],key=lambda r:r[1]);
        lines += [f'- {best[0]} leads regional revenue with INR {best[1]}.',f'- {cat[0]} leads category revenue with INR {cat[1]}.','- Pouch and Bottle have zero recorded sales; this does not prove lack of demand or available inventory.','- Unknown region revenue is INR 80 and remains included in totals.','']
        (OUT/'report.md').write_text('\n'.join(lines),encoding='utf-8')
        print(f'PASS: {count} sales, INR {revenue}; reports saved in outputs/')
if __name__ == '__main__':
    main()
