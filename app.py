"""
Sort It Right — Flask Backend
COF Center for Sustainability & the Environment
Wentworth Institute of Technology, 2026
"""

import sqlite3
import os
from flask import Flask, jsonify, request, render_template, g

app = Flask(__name__)

DB_PATH = os.path.join(os.path.dirname(__file__), "sortitright.db")
SCHEMA_PATH = os.path.join(os.path.dirname(__file__), "schema.sql")


# ── DATABASE HELPERS ────────────────────────────────────────────────────────

def get_db():
    """Return a per-request database connection (stored on Flask's g object)."""
    if "db" not in g:
        g.db = sqlite3.connect(DB_PATH)
        g.db.row_factory = sqlite3.Row  # rows behave like dicts
    return g.db


@app.teardown_appcontext
def close_db(error=None):
    db = g.pop("db", None)
    if db is not None:
        db.close()


def init_db():
    """Create tables and seed data if the database does not exist yet."""
    if not os.path.exists(DB_PATH):
        with app.app_context():
            db = get_db()
            with open(SCHEMA_PATH, "r") as f:
                db.executescript(f.read())
            db.commit()
            print("Database initialised from schema.sql")


# ── ROUTES ──────────────────────────────────────────────────────────────────

@app.route("/")
def index():
    return render_template("index.html")


@app.route("/api/categories")
def api_categories():
    """Return all waste categories."""
    db = get_db()
    rows = db.execute(
        "SELECT slug, name, icon, color_bg, color_text, color_border FROM categories ORDER BY id"
    ).fetchall()
    return jsonify([dict(r) for r in rows])


@app.route("/api/items")
def api_items():
    """
    Return items, optionally filtered.

    Query params:
        q        (str)  — search term matched against name
        category (str)  — category slug (recycle | compost | landfill | hazard)
    """
    db = get_db()
    q        = request.args.get("q", "").strip()
    category = request.args.get("category", "").strip()

    sql    = "SELECT i.id, i.name, i.icon, i.category, i.tip, i.campus_note, c.name AS category_name FROM items i JOIN categories c ON c.slug = i.category WHERE 1=1"
    params = []

    if q:
        sql += " AND i.name LIKE ?"
        params.append(f"%{q}%")

    if category:
        sql += " AND i.category = ?"
        params.append(category)

    sql += " ORDER BY i.category, i.name"

    rows = db.execute(sql, params).fetchall()
    return jsonify([dict(r) for r in rows])


@app.route("/api/items/<int:item_id>")
def api_item_detail(item_id):
    """Return a single item by ID."""
    db = get_db()
    row = db.execute(
        "SELECT i.*, c.name AS category_name, c.icon AS category_icon, c.color_bg, c.color_text FROM items i JOIN categories c ON c.slug = i.category WHERE i.id = ?",
        (item_id,),
    ).fetchone()
    if row is None:
        return jsonify({"error": "Item not found"}), 404
    return jsonify(dict(row))


@app.route("/api/game/random")
def api_game_random():
    """
    Return N random items for the sorting game.

    Query params:
        count (int) — number of items to return (default 20, max 35)
    """
    db    = get_db()
    count = min(int(request.args.get("count", 20)), 35)
    rows  = db.execute(
        "SELECT id, name, icon, category FROM items ORDER BY RANDOM() LIMIT ?",
        (count,),
    ).fetchall()
    return jsonify([dict(r) for r in rows])


@app.route("/api/stats")
def api_stats():
    """Return a summary count of items per category."""
    db   = get_db()
    rows = db.execute(
        """
        SELECT c.name, c.slug, c.icon, COUNT(i.id) AS total
        FROM categories c
        LEFT JOIN items i ON i.category = c.slug
        GROUP BY c.slug
        ORDER BY c.id
        """
    ).fetchall()
    return jsonify([dict(r) for r in rows])


# ── ENTRY POINT ─────────────────────────────────────────────────────────────

if __name__ == "__main__":
    init_db()
    app.run(debug=True, port=5000)
