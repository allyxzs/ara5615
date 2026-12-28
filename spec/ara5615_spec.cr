require "spec"
require "../src/ara5615"

describe Ara5615 do
  it "identifies itself in three languages" do
    Ara5615.summary("en").should contain("ARA 5615")
    Ara5615.summary("pt").should contain("ARA 5615")
    Ara5615.summary("es").should contain("ARA 5615")
  end

  it "has ideas in EN, PT and ES" do
    Ara5615::IDEAS.size.should eq(4)
    Ara5615::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5615.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5615::Task.new("a", true), Ara5615::Task.new("b")]
    Ara5615.tasks_done(tasks).should eq(1)
    guests = [Ara5615::Guest.new("Ana", 1, true), Ara5615::Guest.new("Bob", 2)]
    Ara5615.confirmed_count(guests).should eq(1)
    Ara5615.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5615.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5615::Moment.new("20:00", "toast"), Ara5615::Moment.new("19:00", "arrival")]
    Ara5615.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5615.search_ideas("", "en").size.should eq(4)
    Ara5615.privacy_note("en").should contain("device")
    Ara5615.privacy_note("pt").should contain("aparelho")
    Ara5615.privacy_note("es").should contain("dispositivo")
  end
end
