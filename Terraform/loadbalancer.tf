resource "aws_lb" "alb_1" {

  name               = "project9-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.sg_1.id
  ]

  subnets = [
    aws_subnet.subnet_1.id,
    aws_subnet.subnet_2.id
  ]

  tags = {
    Name = "project9-alb"
  }
}

resource "aws_lb_target_group" "tg_1" {

  name     = "project9-tg"
  port     = 5000
  protocol = "HTTP"

  vpc_id = aws_vpc.vpc_1.id

  health_check {
    path = "/"
    port = "traffic-port"
  }

  tags = {
    Name = "project9-tg"
  }
}

resource "aws_lb_target_group_attachment" "app1" {

  target_group_arn = aws_lb_target_group.tg_1.arn
  target_id        = aws_instance.app_server_1.id
  port             = 5000

}

resource "aws_lb_target_group_attachment" "app2" {

  target_group_arn = aws_lb_target_group.tg_1.arn
  target_id        = aws_instance.app_server_2.id
  port             = 5000

}

resource "aws_lb_listener" "listener_1" {

  load_balancer_arn = aws_lb.alb_1.arn

  port     = 80
  protocol = "HTTP"

  default_action {

    type             = "forward"
    target_group_arn = aws_lb_target_group.tg_1.arn

  }

}