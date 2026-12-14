Create Database Student;
Use Student;
Create table RR (Std_Name char(30), Std_ID Int auto_increment primary key, Age int check (age>=20), city char(20) default"Chennai",Ph_No int not null, Mark int unique);
create table Marks (Std_ID int, Subject varchar(30), Marks int, foreign key (Std_ID) references RR(Std_ID));
Insert into RR (Std_Name, Age, Ph_No, Mark) values ("Deva", 20, 67890, 78), ("Akshu", 22, 987654, 80);
Select* from RR;
Insert into Marks Values (1, "Tamil", 78), (2, "Maths", 80);
Drop table Marks;
Select * From Marks;