# Command-line demo for ARA 5572 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5572"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5572.summary(lang)
puts Ara5572.privacy_note(lang)
puts
puts "== Ideas =="
Ara5572::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5572.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5572.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5572.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5572::Task.new("venue", true), Ara5572::Task.new("cake")]
guests = [Ara5572::Guest.new("Ana", 1, true), Ara5572::Guest.new("Bob", 1)]
moments = [Ara5572::Moment.new("19:00", "arrival"), Ara5572::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5572.tasks_done(tasks)}/#{tasks.size} (#{Ara5572.progress(Ara5572.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5572.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5572.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5572.budget_share(195.5, guests.size)}"
puts Ara5572.retrospective(moments, lang)
puts Ara5572.welcome("Allyson", lang)
