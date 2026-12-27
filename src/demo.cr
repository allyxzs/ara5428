# Command-line demo for ARA 5428 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5428"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5428.summary(lang)
puts Ara5428.privacy_note(lang)
puts
puts "== Ideas =="
Ara5428::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5428.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5428.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5428.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5428::Task.new("venue", true), Ara5428::Task.new("cake")]
guests = [Ara5428::Guest.new("Ana", 1, true), Ara5428::Guest.new("Bob", 1)]
moments = [Ara5428::Moment.new("19:00", "arrival"), Ara5428::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5428.tasks_done(tasks)}/#{tasks.size} (#{Ara5428.progress(Ara5428.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5428.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5428.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5428.budget_share(195.5, guests.size)}"
puts Ara5428.retrospective(moments, lang)
puts Ara5428.welcome("Allyson", lang)
