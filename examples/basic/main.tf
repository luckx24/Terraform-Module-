module "example_ec2" {
  source = "../../"

  name          = "my-demo"
  instance_type = "t3.micro"
  region        = "ap-south-1"
}
