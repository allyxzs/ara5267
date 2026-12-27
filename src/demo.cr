# Command-line demo for ARA 5267 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5267"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5267.summary(lang)
puts Ara5267.privacy_note(lang)
puts
puts "== Ideas =="
Ara5267::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5267.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5267.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5267.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5267::Task.new("venue", true), Ara5267::Task.new("cake")]
guests = [Ara5267::Guest.new("Ana", 1, true), Ara5267::Guest.new("Bob", 1)]
moments = [Ara5267::Moment.new("19:00", "arrival"), Ara5267::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5267.tasks_done(tasks)}/#{tasks.size} (#{Ara5267.progress(Ara5267.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5267.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5267.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5267.budget_share(195.5, guests.size)}"
puts Ara5267.retrospective(moments, lang)
puts Ara5267.welcome("Allyson", lang)
