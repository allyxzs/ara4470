# Command-line demo for ARA 4470 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4470"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4470.summary(lang)
puts Ara4470.privacy_note(lang)
puts
puts "== Ideas =="
Ara4470::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4470.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4470.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4470.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4470::Task.new("venue", true), Ara4470::Task.new("cake")]
guests = [Ara4470::Guest.new("Ana", 1, true), Ara4470::Guest.new("Bob", 1)]
moments = [Ara4470::Moment.new("19:00", "arrival"), Ara4470::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4470.tasks_done(tasks)}/#{tasks.size} (#{Ara4470.progress(Ara4470.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4470.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4470.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4470.budget_share(195.5, guests.size)}"
puts Ara4470.retrospective(moments, lang)
puts Ara4470.welcome("Allyson", lang)
