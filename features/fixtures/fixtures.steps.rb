Given('the text file fixture {string}') do |filename|
  @file_input = File.read("./fixtures/text/#{filename}")
end
