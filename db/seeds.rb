files = [
  Rails.root.join('db', 'seeds', '01_apartments.rb'),
  Rails.root.join('db', 'seeds', '02_surveys.rb'),
  Rails.root.join('db', 'seeds', '03_questions.rb'),
  Rails.root.join('db', 'seeds', '04_answers.rb')
]

files.each do |file|
  next unless File.exist?(file)

  load file
end
