terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "aws-cicd-pipeline-automation/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region     = var.region
  access_key = "YOUR_AWS_ACCESS_KEY"
  secret_key = "YOUR_AWS_SECRET_KEY"
}

resource "aws_ecr_repository" "app_repo" {
  name = "cicd-fastapi-service"
}

resource "aws_ecs_cluster" "cluster" {
  name = "cicd-ecs-cluster"
}

resource "aws_ecs_task_definition" "task" {
  family                   = "cicd-fastapi-task"
  network_mode              = "awsvpc"
  requires_compatibilities  = ["FARGATE"]
  cpu                       = "256"
  memory                    = "512"
  container_definitions     = jsonencode([
    {
      name      = "cicd-fastapi-service"
      image     = "YOUR_ECR_REPO_URL:latest"
      essential = true
      portMappings = [{ containerPort = 80, hostPort = 80 }]
    }
  ])
}

resource "aws_ecs_service" "service" {
  name            = "cicd-fastapi-service"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.task.arn
  launch_type     = "FARGATE"
  desired_count   = 1

  network_configuration {
    subnets         = ["subnet-xxxxxxxx"]
    assign_public_ip = true
  }
}
