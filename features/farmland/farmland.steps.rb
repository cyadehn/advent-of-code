When('Adventer calculates distance starting at {string}') do |starting_pos|
  @distance = Adventer.garden(starting_pos, @file_input)
end

Then('the distance traveled is {int}') do |distance|
  expect(@distance).to be == distance
end
