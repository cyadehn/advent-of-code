When('Adventer counts tree squares') do
  @square_num = Adventer.count_squares(@input)
end

Then('number of squares is {int}') do |intended_num|
  expect(@square_num).to be == intended_num
end
