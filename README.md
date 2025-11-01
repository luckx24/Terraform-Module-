# terraform-aws-ec2-instance-yashtembhare

A Terraform module to create a single AWS EC2 instance with optional security group and keypair.

## Usage

```hcl
module "ec2" {
  source = "github.com/Yash-Tembhare/terraform-aws-ec2-instance-yashtembhare"
  name   = "demo"
}
```

## Inputs
| Name | Type | Default | Description |
|------|------|----------|-------------|
| region | string | ap-south-1 | AWS region |
| name | string | example-ec2 | Instance name |
| ami | string | "" | Optional AMI ID |
| instance_type | string | t3.micro | EC2 type |
| key_name | string | "" | Optional keypair name |
| vpc_security_group_ids | list(string) | [] | Optional list of SG IDs |

## Outputs
| Name | Description |
|------|--------------|
| instance_id | ID of the EC2 instance |
| public_ip | Public IP of the instance |
| security_group_ids | Security groups used |

## License
MIT © [Yash Tembhare](https://github.com/Yash-Tembhare)
