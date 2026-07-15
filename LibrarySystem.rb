class Book
  attr_reader :title,:author
  attr_accessor :available

  def initialize(title,author)
    @title=title
    @author=author
    @available=true
  end
end

class Member
  attr_reader :name,:member_id

  def initialize(name,member_id)
    @name=name
    @member_id=member_id
  end
end

class Loan
  attr_reader :book,:member

  def initialize(book,member)
    @book=book
    @member=member
  end
end

class Library

  def initialize
    @books=[]
    @members=[]
    @loans =[]
  end

  def add_book(book)
    @books.push(book)
  end

  def register_member(member)
    @members.push(member)
  end

  def borrow_book(book, member)

    if book.available
      book.available = false
      loan = Loan.new(book, member)
      @loans.push(loan)
      puts "#{member.name} borrowed #{book.title}"

    else
      puts "#{book.title} is not available."
    end

  end

  def return_book(book)

    if book.available
      puts "#{book.title} is already in the library."

    else
      book.available = true
      @loans.delete_if do |loan|
        loan.book == book
      end
      puts "#{book.title} has been returned."
    end

  end

  def show_loans

    puts "Current Loans:"
    @loans.each do |loan|
      puts "#{loan.book.title}: #{loan.member.name}"
    end

  end

end

library = Library.new

book1 = Book.new("Ruby Basics", "Ali")
book2 = Book.new("OOP in Ruby", "Sara")
member1 = Member.new("Ahmed", "M101")
member2 = Member.new("Fatima", "M102")
library.add_book(book1)
library.add_book(book2)

library.register_member(member1)
library.register_member(member2)
library.borrow_book(book1, member1)
library.borrow_book(book1, member2)

library.borrow_book(book2, member2)

library.show_loans
library.return_book(book1)

library.show_loans