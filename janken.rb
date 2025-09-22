HANDS = ["グー","チョキ","パー"]
DIRECTIONS = ["上","下","左","右"]

#じゃんけん
def judege_janken(user,computer)
  if user == computer
    :draw
  elsif (user == 0 && computer == 1) || (user == 1 && computer == 2) || (user == 2 && computer ==0)
    :win
  else
    :lose
  end
end

def play_janken
  loop do
    puts "じゃんけんを開始します"
    puts "じゃんけん…"
    puts "0:グー、1:チョキ、2:パー、3:戦わない(終了)  のいずれかを入力してください。"
    user_hand = gets.to_i

    if user_hand == 3
      puts "ゲームを終了します。"
      return :exit
    end

    unless(0..2).include?(user_hand)
      puts "0〜3で選んでください。"
      next
    end

    computer_hand = rand(3)

    puts "あなた:#{HANDS[user_hand]}を出しました。"
    puts "相手:#{HANDS[computer_hand]}を出しました。"

    result = judege_janken(user_hand,computer_hand)

    case result
    when :draw
      puts "あいこです。もう一度！"
    when :win
      puts "あなたの勝ち！"
      return ["あなた","コンピュータ"] #attacker,defender
    when :lose
      puts "相手の勝ち！"
      return ["コンピュータ","あなた"] #attacker,defender
    end
  end
end

#あっち向いてホイ
def play_acchimuite_hoi(attacker,defender)
  puts "あっち向いて〜"

  loop do
    puts "0:上、1:下、2:左、3:右 のいずれかを選んでください。"
    user_direction = gets.to_i

    unless(0..3).include?(user_direction)
      puts "0~3で選んでください。"
      next
    end

    puts "ホイ！"
    computer_direction = rand(4)

    if attacker == "あなた"
      puts "あなた:#{DIRECTIONS[user_direction]}"
      puts "相手:#{DIRECTIONS[computer_direction]}"
      if user_direction == computer_direction
        puts "あなたの勝ち！"
        return :win
      else
          puts "残念！もう一度じゃんけん！"
          return :retry
      end
    else
      puts "相手:#{DIRECTIONS[computer_direction]}"
      puts "あなた:#{DIRECTIONS[user_direction]}"
      if user_direction == computer_direction
        puts "相手の勝ち！"
        return :lose
      else
        puts "セーフ！もう一度じゃんけん！"
        return :retry
      end
    end
  end
end

loop do
  attacker_defender = play_janken
  break if attacker_defender == :exit

  attacker,difender = attacker_defender
  result = play_acchimuite_hoi(attacker,difender)
  break unless result == :retry
end