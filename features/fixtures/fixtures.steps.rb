Given('the text file fixture {string}') do |filename|
  @shed = File.read("./fixtures/text/#{filename}")
end
