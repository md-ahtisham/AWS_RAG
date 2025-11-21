provider "aws" {
  region = "us-west-2"  
}

module "bedrock_kb" {
  source = "../modules/bedrock_kb" 

  knowledge_base_name        = "my-bedrock-kb"
  knowledge_base_description = "Knowledge base connected to Aurora Serverless database"

  # Copy from stack1_output.txt: aurora_arn
  aurora_arn        = "arn:aws:rds:us-west-2:390625472434:cluster:my-aurora-serverless"
  
  aurora_db_name    = "postgres"
  
  # Copy from stack1_output.txt: aurora_endpoint
  aurora_endpoint   = "my-aurora-serverless.cluster-csafo8uqyrh3.us-west-2.rds.amazonaws.com"
  
  aurora_table_name = "bedrock_integration.bedrock_kb"
  aurora_primary_key_field = "id"
  aurora_metadata_field = "metadata"
  aurora_text_field = "chunks"
  aurora_verctor_field = "embedding"
  aurora_username   = "dbadmin"
  
  # Copy from stack1_output.txt: rds_secret_arn
  aurora_secret_arn = "arn:aws:secretsmanager:us-west-2:390625472434:secret:my-aurora-serverless-GmSEPc"
  
  # Copy from stack1_output.txt: s3_bucket_name
  s3_bucket_arn = "arn:aws:s3:::bedrock-kb-390625472434"
}

