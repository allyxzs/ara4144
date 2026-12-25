# Command-line demo for ARA 4144 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4144"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4144.summary(lang)
puts Ara4144.privacy_note(lang)
puts
puts "== Ideas =="
Ara4144::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4144.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4144.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4144.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4144::Task.new("venue", true), Ara4144::Task.new("cake")]
guests = [Ara4144::Guest.new("Ana", 1, true), Ara4144::Guest.new("Bob", 1)]
moments = [Ara4144::Moment.new("19:00", "arrival"), Ara4144::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4144.tasks_done(tasks)}/#{tasks.size} (#{Ara4144.progress(Ara4144.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4144.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4144.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4144.budget_share(195.5, guests.size)}"
puts Ara4144.retrospective(moments, lang)
puts Ara4144.welcome("Allyson", lang)
