# Command-line demo for ARA 4385 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4385"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4385.summary(lang)
puts Ara4385.privacy_note(lang)
puts
puts "== Ideas =="
Ara4385::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4385.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4385.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4385.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4385::Task.new("venue", true), Ara4385::Task.new("cake")]
guests = [Ara4385::Guest.new("Ana", 1, true), Ara4385::Guest.new("Bob", 1)]
moments = [Ara4385::Moment.new("19:00", "arrival"), Ara4385::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4385.tasks_done(tasks)}/#{tasks.size} (#{Ara4385.progress(Ara4385.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4385.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4385.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4385.budget_share(195.5, guests.size)}"
puts Ara4385.retrospective(moments, lang)
puts Ara4385.welcome("Allyson", lang)
