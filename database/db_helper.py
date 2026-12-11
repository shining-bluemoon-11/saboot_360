
import sqlite3
from pathlib import Path

DB_PATH = Path(__file__).resolve().parent/"forensic.db"


# 1. Connect to database
def get_connection():

    connection = sqlite3.connect(DB_PATH)

    connection.row_factory = sqlite3.Row

    connection.execute("PRAGMA foreign_keys = ON")

    return connection


# 2. Create a case
def create_case(case_id, title, description, investigator_id):

    connection = get_connection()

    try:
        connection.execute(
            """
            INSERT INTO cases
            (case_id, case_title, description, investigator_id)
            VALUES (?, ?, ?, ?)
            """,
            (case_id, title, description, investigator_id)
        )

        connection.commit()
        return True

    finally:
        connection.close()


# 3. Add evidence
def add_evidence(evidence_id, case_id, evidence_type,
                 description, file_name, file_path, recorded_by):

    connection = get_connection()

    try:
        connection.execute(
            """
            INSERT INTO evidence
            (evidence_id, case_id, evidence_type,
             description, file_name, file_path, recorded_by)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """,
            (evidence_id, case_id, evidence_type,
             description, file_name, file_path, recorded_by)
        )

        connection.commit()
        return True

    finally:
        connection.close()


# 4. Retrieve evidence by ID
def get_evidence(evidence_id):

    connection = get_connection()

    try:
        result = connection.execute(
            """
            SELECT *
            FROM evidence
            WHERE evidence_id = ?
            """,
            (evidence_id,)
        ).fetchone()

        return dict(result) if result else None

    finally:
        connection.close()


# 5. Retrieve all evidence belonging to a case
def get_case_evidence(case_id):

    connection = get_connection()

    try:
        results = connection.execute(
            """
            SELECT *
            FROM evidence
            WHERE case_id = ?
            """,
            (case_id,)
        ).fetchall()

        return [dict(row) for row in results]

    finally:
        connection.close()


# 6. Update verification status
def update_verification_status(evidence_id, status):

    connection = get_connection()

    try:
        cursor = connection.execute(
            """
            UPDATE evidence
            SET verification_status = ?
            WHERE evidence_id = ?
            """,
            (status, evidence_id)
        )

        connection.commit()

        return cursor.rowcount > 0

    finally:
        connection.close()


# 7. Retrieve detections by evidence ID
def get_detections(evidence_id):

    connection = get_connection()

    try:
        results = connection.execute(
            """
            SELECT *
            FROM detections
            WHERE evidence_id = ?
            """,
            (evidence_id,)
        ).fetchall()

        return [dict(row) for row in results]

    finally:
        connection.close()


# 8. Retrieve audit events by case ID
def get_audit_events(case_id):

    connection = get_connection()

    try:
        results = connection.execute(
            """
            SELECT *
            FROM audit_events
            WHERE case_id = ?
            """,
            (case_id,)
        ).fetchall()

        return [dict(row) for row in results]

    finally:
        connection.close()
