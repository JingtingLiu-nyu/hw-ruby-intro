# When done, submit this entire file to the autograder.

# Part 1

def sum(arr)
  # YOUR CODE HERE
  if arr.empty? 
    return 0
  else
    ans = 0
    arr.each do |x|
      ans+=x
    end
    return ans
  end
end

def max_2_sum(arr)
  # YOUR CODE HERE
  if arr.empty?
    return 0
  elsif arr.length == 1
    return arr[0]
  else
    sorted = arr.sort
    return sorted[-1] + sorted[-2]
  end
end

def sum_to_n?(arr, n)
  # YOUR CODE HERE
  (0...arr.length).each do |i|
    ((i+1)...arr.length).each do |j|
      if arr[i]+arr[j]==n
        return true
      end
    end
    end
  return false
end

# Part 2

def hello(name)
  # YOUR CODE HERE
    return "Hello, "+ name
  
end

def starts_with_consonant?(s)
  # YOUR CODE HERE
  return false if s.empty?
  first =s[0].downcase
  if first.match?(/[a-z]/) && !"aeiou".include?(first)
    return true
  else 
    return false
  end

end

def binary_multiple_of_4?(s)
  # YOUR CODE HERE
  return false unless s.match?(/\A[01]+\z/)

  number = s.to_i(2)

  if number % 4 == 0
    return true
  else
    return false
  end
end

# Part 3

class BookInStock
  attr_accessor :isbn, :price

  def initialize(isbn, price)
    if isbn.empty? || price <= 0
      raise ArgumentError
    end

    @isbn = isbn
    @price = price
  end

  def price_as_string
    return format("$%.2f", @price)
  end
end
