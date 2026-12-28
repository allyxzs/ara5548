# Command-line demo for ARA 5548 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5548"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5548.summary(lang)
puts Ara5548.privacy_note(lang)
puts
puts "== Ideas =="
Ara5548::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5548.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5548.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5548.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5548::Task.new("venue", true), Ara5548::Task.new("cake")]
guests = [Ara5548::Guest.new("Ana", 1, true), Ara5548::Guest.new("Bob", 1)]
moments = [Ara5548::Moment.new("19:00", "arrival"), Ara5548::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5548.tasks_done(tasks)}/#{tasks.size} (#{Ara5548.progress(Ara5548.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5548.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5548.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5548.budget_share(195.5, guests.size)}"
puts Ara5548.retrospective(moments, lang)
puts Ara5548.welcome("Allyson", lang)
