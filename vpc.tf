##Creo la red vpc##
resource "aws_vpc" "servidores" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "red-servidores"
  }
}

##Creo la subred##
resource "aws_subnet" "servidores" {
  vpc_id     = aws_vpc.servidores.id
  cidr_block = var.subnet_cidr

  tags = {
    Name = "subred-servidores"
  }
}

##Creo el internet gateway##
resource "aws_internet_gateway" "servidores" {
  vpc_id = aws_vpc.servidores.id
  tags = {
    Name = "igw-servidores"
  }
}

##Creo la tabla de rutas##
resource "aws_route_table" "servidores" {
  vpc_id = aws_vpc.servidores.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.servidores.id
  }
  tags = {
    Name = "default route to servidores"
  }
}

###Asocio la tabla de rutas a la subred##
resource "aws_route_table_association" "servidores" {
  subnet_id      = aws_subnet.servidores.id
  route_table_id = aws_route_table.servidores.id
}