# Command-line demo for ARA 5314 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5314"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5314.summary(lang)
puts Ara5314.privacy_note(lang)
puts
puts "== Ideas =="
Ara5314::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5314.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5314.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5314.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5314::Task.new("venue", true), Ara5314::Task.new("cake")]
guests = [Ara5314::Guest.new("Ana", 1, true), Ara5314::Guest.new("Bob", 1)]
moments = [Ara5314::Moment.new("19:00", "arrival"), Ara5314::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5314.tasks_done(tasks)}/#{tasks.size} (#{Ara5314.progress(Ara5314.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5314.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5314.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5314.budget_share(195.5, guests.size)}"
puts Ara5314.retrospective(moments, lang)
puts Ara5314.welcome("Allyson", lang)
