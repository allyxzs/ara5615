# Command-line demo for ARA 5615 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5615"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5615.summary(lang)
puts Ara5615.privacy_note(lang)
puts
puts "== Ideas =="
Ara5615::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5615.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5615.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5615.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5615::Task.new("venue", true), Ara5615::Task.new("cake")]
guests = [Ara5615::Guest.new("Ana", 1, true), Ara5615::Guest.new("Bob", 1)]
moments = [Ara5615::Moment.new("19:00", "arrival"), Ara5615::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5615.tasks_done(tasks)}/#{tasks.size} (#{Ara5615.progress(Ara5615.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5615.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5615.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5615.budget_share(195.5, guests.size)}"
puts Ara5615.retrospective(moments, lang)
puts Ara5615.welcome("Allyson", lang)
