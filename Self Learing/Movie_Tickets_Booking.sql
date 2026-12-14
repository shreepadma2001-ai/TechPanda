create database Movie_Tickets_Booking;
Use Movie_Tickets_Booking;
Create table Customer (Ticket_Num int primary key auto_increment,Cus_Name Varchar(20), Movie varchar(20), Screen varchar(30), seats varchar(20), Show_Time Varchar(20), Ph_No int unique, Age int Check(Age>=18), Rateing int not null, Location varchar(30) default("chennai"));
Create table Ticket_available (Ticket_Num int, Payments bigint, Screen varchar(20), foreign key (Ticket_Num) references Customer (Ticket_Num));
Insert into Customer (Cus_Name, Movie, Screen, seats, Show_Time, Ph_No, Age, Rateing) Values 
("Deva", "Tirupachi", "Audi5", "A1-A2", "11:30pm", 8749087, 20, 5),
("Akshaya", "Bagavathi", "Audi3", "A3-A9", "10:20Am", 3456789, 20, 4),
("Uthra", "Gili", "Padmam2", "G10-G15", "9:00Am", 1234567, 18, 5),
("Priya", "Padaiaapa", "Padmam5", "H-10-H13", "11:00Am", 987636415, 22, 3),
("Mani", "Arul", "Padmam2", "K-5-K8", "2:30Pm", 546327, 18, 2.5),
("Hussan", "Roja", "Audi9", "J-11-J19", "1:20Pm", 534672, 28, 3),
("Trishala", "Jananayagan", "Audi1", "A1-A25", "4:00Am", 5463738, 22, 5),
("Sanjay", "Bagavathi", "Audi3", "A3-A9", "10:20Am", 7648918, 20, 4);
Select * from Customer;

Insert into Ticket_available Values (1, 2000, "A1-A2"), (2, 2500, "A3-A9");
update Customer set Location= "Bangalore" where Ticket_Num=1;
Select * from Ticket_available;