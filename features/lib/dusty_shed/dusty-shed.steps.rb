When('Adventer analyzes shed inventory') do
  @analyzed = Adventer.analyze_shed(@file_input)
end

Then('the three most common ids are') do |table|
  expect(@analyzed.sort).to eql(table.raw)
end

Then('the multiplied result is {int}') do |result|
  expect(Adventer.calculate_shed(@analyzed)).to be == result
end
