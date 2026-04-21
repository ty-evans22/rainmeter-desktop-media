--[[
  BEARS DESK - STATE CONTROLLER
  Runs every 1000ms. Reads WebNowPlaying data,
  sets SkinState and SpotifyPlaying variables, then
  triggers show/hide on all dependent meters.

  States:
    0 = Default (Bears logo)
    1 = Spotify playing
]]

function Initialize()
  -- Nothing needed on init; Update() handles everything.
end

function Update()
  -- Read current values from measures (set in MediaDisplay.ini)
  local title  = SKIN:GetMeasure('MeasureTitle'):GetStringValue()
  local state  = SKIN:GetMeasure('MeasurePlayerState'):GetValue()  -- 1=playing, 2=paused, 3=stopped

  -- Determine skin state
  local newState = 0        -- default: Bears
  local isPlaying = 0

  if (state == 1 or state == 2) and trackTitle ~= '' then
    -- Spotify (or any media player) is actively playing
    newState = 1
    isPlaying = 1
  end

  -- Write state back into skin variables so meters can read them
  SKIN:Bang('!SetVariable', 'SkinState', newState)
  SKIN:Bang('!SetVariable', 'SpotifyPlaying', isPlaying)

  -- Show/hide song info elements (title, artist, timeline, controls)
  local showMusic = (isPlaying == 1) and 1 or 0
  SetMusicUIVisibility(showMusic)

  -- Swap center image
  UpdateCenterImage(newState)
end

function SetMusicUIVisibility(show)
  local action = show == 1 and '!ShowMeterGroup' or '!HideMeterGroup'
  SKIN:Bang(action, 'MusicUI')
end

function UpdateCenterImage(state)
  -- For state 0 and 2 we show the static image meter; for state 1 we show album art meter
  if state == 1 then
    SKIN:Bang('!HideMeter', 'MeterStaticCenter')
    SKIN:Bang('!ShowMeter', 'MeterAlbumArt')
    SKIN:Bang('!ShowMeter', 'MeterAlbumArtFrame')
  else
    SKIN:Bang('!ShowMeter', 'MeterStaticCenter')
    SKIN:Bang('!HideMeter', 'MeterAlbumArt')
    SKIN:Bang('!HideMeter', 'MeterAlbumArtFrame')
  end

  SKIN:Bang('!Redraw')
end
