class HypnosisController < ApplicationController
  # フィクション専用ゲーム。登場人物は全員架空の成人キャラクターです。
  CHARACTERS = [
    {
      name: "佐倉みお（大学の先輩・21）",
      lines: [
        "「え、なに…？ じっと見ないでよ…」",
        "「なんか…頭がぼーっとしてきた…」",
        "「声が…すごく近くに聞こえる…」",
        "「もう…逆らえないかも…♡」"
      ]
    },
    {
      name: "高嶺りん（会社の同期・24）",
      lines: [
        "「会議中だよ？ …なに、その目」",
        "「ちょっと…眠くなってきた…」",
        "「合言葉…聞いたことある気がする…」",
        "「わかったよ…言うとおりにするから…♡」"
      ]
    },
    {
      name: "白瀬ゆき（カフェ店員・22）",
      lines: [
        "「いらっしゃせー！ …あれ、今なにか…？」",
        "「レジ打ちながら…目が離せない…」",
        "「常連さんの声って…落ち着く…」",
        "「注文…全部聞いちゃいそう…♡」"
      ]
    }
  ].freeze

  COMMANDS = {
    "gaze" => { label: "👀 目を見つめる", gain: 12 },
    "voice" => { label: "🎧 声を聞かせる", gain: 18 },
    "keyword" => { label: "🔑 合言葉を言う", gain: 25 }
  }.freeze

  STAGES = %w[覚醒 まどろみ 暗示受容 深催眠 完全支配♡].freeze

  def index
    @characters = CHARACTERS
    @commands = COMMANDS
    @target = session[:target]
    @depth = session[:depth].to_i
    @stage = STAGES[[@depth / 25, 4].min]
    @line = current_line
  end

  def select_target
    idx = params[:target].to_i
    session[:target] = idx if CHARACTERS[idx]
    session[:depth] = 0
    redirect_to root_path
  end

  def command
    cmd = COMMANDS[params[:command]]
    if session[:target] && cmd
      session[:depth] = [session[:depth].to_i + cmd[:gain], 100].min
    end
    redirect_to root_path
  end

  def reset
    session.delete(:target)
    session.delete(:depth)
    redirect_to root_path
  end

  private

  def current_line
    return nil if session[:target].nil?

    char = CHARACTERS[session[:target]]
    line_idx = [@depth / 28, 3].min
    char[:lines][line_idx]
  end
end
