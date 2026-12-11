"""报价查询服务：集中维护最新报价与历史报价的 SQL 排序规则。"""
from app.database import connect


def latest_quotes(codes):
    """按传入货号顺序返回每个货号最新的一条报价；不存在时返回 None。"""
    results = []
    with connect() as db:
        for code in codes:
            row = db.execute(
                """SELECT q.*, b.filename AS batch_filename
                   FROM quotes q
                   LEFT JOIN batches b ON b.id = q.batch_id
                   WHERE q.product_code = ?
                   ORDER BY q.quote_date DESC, q.quote_time DESC, q.id DESC
                   LIMIT 1""",
                (code,),
            ).fetchone()
            results.append(dict(row) if row else None)
    return results


def history(code):
    """返回指定货号全部报价历史，保留完整原始报价并按最新优先排序。"""
    with connect() as db:
        rows = db.execute(
            """SELECT q.*, b.filename
               FROM quotes q
               LEFT JOIN batches b ON b.id = q.batch_id
               WHERE q.product_code = ?
               ORDER BY q.quote_date DESC, q.quote_time DESC, q.id DESC""",
            (code,),
        ).fetchall()
        return [dict(row) for row in rows]
