from flask import Flask, flash, redirect, render_template, request, url_for
from psycopg2 import IntegrityError

from db import get_connection


app = Flask(__name__)
app.secret_key = "dexvalue-phase3-demo-key"


def fetch_all(query, params=None):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(query, params or ())
            return cur.fetchall()


def execute_query(query, params=None):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(query, params or ())
        conn.commit()


@app.route("/")
def index():
    collection_items = fetch_all(
        """
        SELECT
            ci.item_id,
            au.name AS user_name,
            col.collection_name,
            c.card_name,
            cs.set_name,
            ci.quantity,
            ci.card_condition
        FROM collection_item ci
        JOIN collection col ON ci.collection_id = col.collection_id
        JOIN app_user au ON col.user_id = au.user_id
        JOIN card c ON ci.card_id = c.card_id
        JOIN card_set cs ON c.set_id = cs.set_id
        ORDER BY au.name, col.collection_name, c.card_name;
        """
    )

    cards = fetch_all(
        """
        SELECT
            c.card_id,
            c.card_name,
            c.card_number,
            c.rarity,
            cs.set_name
        FROM card c
        JOIN card_set cs ON c.set_id = cs.set_id
        ORDER BY cs.set_name, c.card_name;
        """
    )

    collections = fetch_all(
        """
        SELECT
            col.collection_id,
            au.name AS user_name,
            col.collection_name
        FROM collection col
        JOIN app_user au ON col.user_id = au.user_id
        ORDER BY au.name, col.collection_name;
        """
    )

    price_history = fetch_all(
        """
        SELECT
            c.card_name,
            cs.set_name,
            ph.market_price,
            ph.source,
            ph.captured_at
        FROM price_history ph
        JOIN card c ON ph.card_id = c.card_id
        JOIN card_set cs ON c.set_id = cs.set_id
        ORDER BY ph.captured_at DESC
        LIMIT 10;
        """
    )

    transactions = fetch_all(
        """
        SELECT
            t.transaction_id,
            au.name AS user_name,
            t.transaction_type,
            t.transaction_date,
            t.total_value,
            t.notes,
            COUNT(ti.transaction_item_id) AS item_count
        FROM transactions t
        JOIN app_user au ON t.user_id = au.user_id
        LEFT JOIN transaction_item ti
            ON t.transaction_id = ti.transaction_id
        GROUP BY
            t.transaction_id,
            au.name,
            t.transaction_type,
            t.transaction_date,
            t.total_value,
            t.notes
        ORDER BY t.transaction_id;
        """
    )

    summary = {
        "collection_item_count": len(collection_items),
        "card_count": len(cards),
        "price_snapshot_count": len(price_history),
        "transaction_count": len(transactions)
    }

    return render_template(
        "index.html",
        collection_items=collection_items,
        cards=cards,
        collections=collections,
        price_history=price_history,
        transactions=transactions,
        summary=summary
    )


@app.route("/collection-items", methods=["POST"])
def create_collection_item():
    collection_id = request.form.get("collection_id")
    card_id = request.form.get("card_id")
    quantity = request.form.get("quantity")
    card_condition = request.form.get("card_condition")

    try:
        execute_query(
            """
            INSERT INTO collection_item
                (collection_id, card_id, quantity, card_condition)
            VALUES (%s, %s, %s, %s);
            """,
            (collection_id, card_id, quantity, card_condition)
        )
        flash("Collection item was added successfully.")
    except IntegrityError:
        flash("That card and condition already exists in the selected collection, or the input violates a database rule.")
    except Exception as error:
        flash(f"Insert failed: {error}")

    return redirect(url_for("index"))


@app.route("/collection-items/<int:item_id>/update", methods=["POST"])
def update_collection_item(item_id):
    quantity = request.form.get("quantity")
    card_condition = request.form.get("card_condition")

    try:
        execute_query(
            """
            UPDATE collection_item
            SET quantity = %s,
                card_condition = %s
            WHERE item_id = %s;
            """,
            (quantity, card_condition, item_id)
        )
        flash("Collection item was updated successfully.")
    except Exception as error:
        flash(f"Update failed: {error}")

    return redirect(url_for("index"))


@app.route("/collection-items/<int:item_id>/delete", methods=["POST"])
def delete_collection_item(item_id):
    try:
        execute_query(
            """
            DELETE FROM collection_item
            WHERE item_id = %s;
            """,
            (item_id,)
        )
        flash("Collection item was deleted successfully.")
    except Exception as error:
        flash(f"Delete failed: {error}")

    return redirect(url_for("index"))


@app.route("/transactions/<int:transaction_id>/delete", methods=["POST"])
def delete_transaction(transaction_id):
    try:
        execute_query(
            """
            DELETE FROM transactions
            WHERE transaction_id = %s;
            """,
            (transaction_id,)
        )
        flash("Transaction was deleted successfully.")
    except Exception as error:
        flash(f"Transaction delete failed: {error}")

    return redirect(url_for("index"))


if __name__ == "__main__":
    app.run(debug=True)