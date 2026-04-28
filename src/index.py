import json

def handler(event, context):
    # Log the event so we can see it in CloudWatch
    print("Received event: " + json.dumps(event, indent=2))

    # Get the bucket name and object key from the S3 event
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = event['Records'][0]['s3']['object']['key']

    print(f"New file uploaded to {bucket}: {key}")

    return {
        'statusCode': 200,
        'body': json.dumps(f'Successfully processed {key}!')
    }