[Variables]

; =========================================================
;  BEARS DESK - SHARED VARIABLES
;  Edit this file to change colors, sizes, and layout.
; =========================================================

; --- Monitor ---
ScreenW=1920
ScreenH=1080

; --- Bears color palette ---
ColorNavy=10,22,40,255
ColorOrange=232,119,34,255
ColorOrangeHex=E87722
ColorWhite=255,255,255,255
ColorWhiteDim=255,255,255,180
ColorOrangeDim=232,119,34,160
ColorOrangeBar=232,119,34,220

; --- Center image ---
CenterImgSize=280
CenterImgX=820
CenterImgY=400

; --- Visualizer ---
BinWidth=10
OverlapBoost=6
CascadesCount=4
; ------------------
FreqMin=20
FreqMax=2000
Bands=120
; ------------------
Sensitivity=40
Attack=30
Decay=80
; ------------------
BlurRadius=1
; ------------------
MinHeight=5
MaxHeight=100

; --- Typography ---
FontFace=Trebuchet MS
FontSizeTitle=28
FontSizeArtist=20
FontSizeTime=16

; --- Song info position (above center image) ---
TitleY=290
ArtistY=360

; --- Title marquee ---
AnimationSpeed = 32
MarqueeBeginWait = 1500
MarqueeEndWait = 1500
Marquee = 0

; --- Timeline bar ---
TimelineX=720
TimelineY=730
TimelineW=480
TimelineH=4

; --- Media controls ---
ControlsY=760
ControlsCenterX=960

; --- State flags (managed by StateController.lua, do not edit manually) ---
; 0=Default(Bears), 1=Spotify, 2=Discord
SkinState=0
SpotifyPlaying=0
