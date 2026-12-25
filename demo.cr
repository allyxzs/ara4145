# Command-line demo for ARA 4145 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4145"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4145.summary(lang)
puts Ara4145.privacy_note(lang)
puts
puts "== Ideas =="
Ara4145::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4145.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4145.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4145.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4145::Task.new("venue", true), Ara4145::Task.new("cake")]
guests = [Ara4145::Guest.new("Ana", 1, true), Ara4145::Guest.new("Bob", 1)]
moments = [Ara4145::Moment.new("19:00", "arrival"), Ara4145::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4145.tasks_done(tasks)}/#{tasks.size} (#{Ara4145.progress(Ara4145.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4145.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4145.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4145.budget_share(195.5, guests.size)}"
puts Ara4145.retrospective(moments, lang)
puts Ara4145.welcome("Allyson", lang)
