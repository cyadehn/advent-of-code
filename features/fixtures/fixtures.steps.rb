Given('the text file fixture {string}') do |filename|
  dir = File.join(__dir__, "text/#{filename}")
  @input = File.read(dir)
end
