use CompanyDB;
 
 ----------------------------PROCEDURE TASK----------------------------------

create table Authors(
	AuthorId int identity(1,1) primary key,
	AuthorName varchar(50) not null
);


INSERT INTO Authors (AuthorName)
VALUES
('Robert C. Martin'),
('Joshua Bloch'),
('Martin Fowler'),
('Andrew Hunt'),
('Erich Gamma');

create table Books(
	BookId int Identity(1,1) primary key,
	Title varchar(100) not Null,
	AuthorId int ,

	foreign key (AuthorId) References Authors(AuthorId)
);

INSERT INTO Books (Title, AuthorId)
VALUES
('Clean Code', 1),
('Clean Architecture', 1),
('Effective Java', 2),
('Refactoring', 3),
('The Pragmatic Programmer', 4),
('Design Patterns', 5);

----------------------PROCEDURE FOR GETALLTITLES------------------------------

create procedure GetAllTitles
As
Begin 
	select Title from Books

END;

Exec GetAllTitles;


---------------------PROCEDURE FOR BOOKS BY SPECIFIC AUTHOR--------------


CREATE PROCEDURE GETBOOKBYAUTHOR
@AuthorName varchar(100)
As
Begin 
	Select b.Title 
	from Books b 
	inner join Authors a
			on b.AuthorId = a.AuthorId
			where a.AuthorName = @AuthorName
End;

Exec GETBOOKBYAUTHOR 'Robert C. Martin';


-------------------------funtion for count the books by the Author---------------------------

Create Function dbo.GetBookCountByAuthor
(
	@AutherName varchar(100)
)
Returns int
AS
begin
	Declare @BookCount Int ;

	Select @BookCount = Count(*)
	from Books b
	INNER JOIN Authors a
	on a.AuthorId = b.AuthorId
	where a.AuthorName = @AutherName;

	Return @BookCount;

End;



SELECT dbo.GetBookCountByAuthor('Robert C. Martin') AS TotalBooks;


