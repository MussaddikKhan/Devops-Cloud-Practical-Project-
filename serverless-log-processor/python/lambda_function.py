import json
import boto3
import uuid

# Connect to DynamoDB
dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table('LogData')

def lambda_handler(event, context):
    # Get the bucket and file name from the S3 event
    bucket = event['Records'][0]['s3']['bucket']['name']
    filename = event['Records'][0]['s3']['object']['key']
    
    print(f"File {filename} uploaded to {bucket}!")
    
    # Write a record to DynamoDB
    response = table.put_item(
        Item={
            'LogID': str(uuid.uuid4()), # Generates a random unique ID
            'FileName': filename,
            'BucketName': bucket,
            'Status': 'Processed Successfully'
        }
    )
    
    return {
        'statusCode': 200,
        'body': json.dumps('Log processed and saved to database!')
    }