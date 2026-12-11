import json
import uuid
import os
from datetime import datetime, timezone

import boto3

dynamodb = boto3.resource("dynamodb")
s3 = boto3.client("s3")

TABLE_NAME = "shopops-incidents"
BUCKET_NAME = "shopops-reports-691842138835"

table = dynamodb.Table(TABLE_NAME)


def lambda_handler(event, context):
    results = []

    for record in event.get("Records", []):
        sns_message = record.get("Sns", {})
        message_text = sns_message.get("Message", "{}")

        try:
            alarm_data = json.loads(message_text)
        except json.JSONDecodeError:
            alarm_data = {"message": message_text}

        incident_id = str(uuid.uuid4())
        timestamp = datetime.now(timezone.utc).isoformat()

        incident = {
            "id": incident_id,
            "timestamp": timestamp,
            "alarm_name": alarm_data.get("AlarmName", "Unknown"),
            "state": alarm_data.get("NewStateValue", "Unknown"),
            "reason": alarm_data.get("NewStateReason", ""),
            "region": alarm_data.get("Region", ""),
            "message": message_text
        }

        table.put_item(Item=incident)

        report_key = f"incidents/{incident_id}.json"

        s3.put_object(
            Bucket=BUCKET_NAME,
            Key=report_key,
            Body=json.dumps(incident, indent=2).encode("utf-8"),
            ContentType="application/json"
        )

        results.append({
            "id": incident_id,
            "s3_key": report_key
        })

    return {
        "statusCode": 200,
        "body": json.dumps(results)
    }
