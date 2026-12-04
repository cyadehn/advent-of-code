When('Adventer counts tree squares') do
  @square_num = Adventer.count_squares(@input)
end

Then('number of squares is {int}') do |intended_num|
  expect(@square_num).to be == intended_num
end

When('Adventer counts possible squares') do
  @possible = Adventer.all_squares(@input)
end

Then('number of possible squares is {int}') do |intended_num|
  expect(@possible.length).to be == intended_num
end

When('Adventer counts trees') do
  @trees = Adventer.tree_coords(@input)
end

Then('number of trees is {int}') do |intended_num|
  pp @trees
  expect(@trees.length).to be == intended_num
end
