%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in F minor"
  opus   = "K.387"
  source = "https://ks15.imslp.org/files/imglnks/usimg/5/5f/IMSLP915044-PMLP536238-E4466_54-56-Scarlatti_-_Keyboard_Sonatas,_L.161-175.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0.5) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeC = \shape #'((0 . -1.5) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0.4) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 1) (0 . -0.5) (0 . 0) (0 . 1)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . -1.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.4))
                        ((0 . 0.2) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . -0.7) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeI = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 6/8
  \key f \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \partial 4. c'''4.-> |
    f,4.-> c-> |
    f,4.-> c''4.->\prall |
    f,4.->\prall c->\prall |
    f,4.->\prall af'-> |
    f4.-> ef,-> |
    af,-> af''->\prall |
    f4.->\prall ef,->\prall |
    af,4.->\prall ef''( |
    
    \barNumberCheck 9
    <df e>4. <df f> |
    <c g'>4.) af'8(\prall g af) |
    g8(\prall f g)  f(\prall e f) |
    e4.\prall bf'8( g c, |
    bf'8 af c,  af' f b, |
    af'8 g c,  g' ef af, |
    g'8 f af,  f' d g, |
    f'8 ef) g,->-\slurShapeH (~  g c ef~ |
    
    \barNumberCheck 17
    ef8 d f~  f b, c |
    d8 b g  f af c |
    d8 b g  f af c,) |
    b4.\prall d' |
    d4. d |
    d4. \appoggiatura { bf'!16 } af4.-\slurShapeD (~ |
    af8 <ef g>) <d f>->(~  q <c ef>) <b d>-. |
    c4. d |
    
    \barNumberCheck 25
    d4. d |
    d4. \appoggiatura { bf'!16 } af4.-\slurShapeD (~ |
    af8 <ef g>) <d f>->(~  q <c ef>) <b d>-. |
    c4-> g'8(  af-> <c, c'>) <b b'>-. |
    <c c'>4-> g'8(  af-> <c, c'>) <b b'>-. |
    <c c'>4-> g'8(  af-> <c, c'>) <b b'>-. |
    \voiceOne c'8->( g) f->(~ \oneVoice <d f> <c ef>) <b d>-. |
    c4-> g8(  af-> <c, c'>) <b b'>-. |
    
    \barNumberCheck 33
    <c c'>4-> g'8(  af-> <c, c'>) <b b'>-. |
    <c c'>4-> g'8(  af-> <c, c'>) <b b'>-. |
    \voiceOne c'8->( g) f->(~ \oneVoice <d f> <c ef>) <b d>-. |
    c4.->
  }
  \repeat volta 2 {
    c''4.-> |
    c,4.-> bf,-> |
    ef,4.-> c'''->\prall ^\trillNatural |
    c,->\prall ^\trillNatural bf,->\prall |
    ef,4.->\prall <g' bf>( |
    
    \barNumberCheck 41
    <af b>4. <af c> |
    <af d>4.) <bf d>( |
    <bf ef>4. <af f'> |
    \voiceOne g'8 f ef) \oneVoice g4. |
    <f g>4. \voiceOne g8( af bf |
    af8 g f)  \osp #'(0 . -2) af( c af |
    \oneVoice g8 bf g  f af f |
    e8 f g)  e,( g bf |
    
    \barNumberCheck 49
    af8 f c'  b d, f |
    e8 g bf  \stemUp df! bf g |
    af8 f) d(~  d c b) |
    c4.\prall ^\trillFlat \stemNeutral g''^\aTempo |
    g4. g |
    g4. \appoggiatura { ef'!16 } df4.->-\slurShapeG (~ |
    df8 <af c>) <g bf>->(~  q <f af>) <e g>-. |
    f4.-> g |
    
    \barNumberCheck 57
    g4. g |
    g4. \appoggiatura { ef'!16 } df4.->(~ |
    df8 <af c>) <g bf>->(~  q <f af>) <e g>-. |
    f4-> c'8(  df-> <f, f'>) <e e'>-. |
    <f f'>4-> c'8(  df-> <f, f'>) <e e'>-. |
    <f f'>4-> c'8(  df-> <f, f'>) <e e'>-. |
    <f f'>8->( <af c>) <g bf>->(~  q <f af>) <e g>-. |
    f4-> c8-\slurShapeI (  df-\insideSlur -> <f, f'>) <e e'>-. |
    
    \barNumberCheck 65
    <f f'>4-> c'8-\slurShapeI (  df-\insideSlur -> <f, f'>) <e e'>-. |
    <f f'>4-> c'8-\slurShapeI (  df-\insideSlur -> <f, f'>) <e e'>-. |
    \voiceOne f'8->( c) bf->(~ \oneVoice <g bf> <f af>) <e g>-. |
    f4.->
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \partial 4. s4.
    s2.*24 |
    
    \barNumberCheck 25
    s2.*6 |
    \voiceFour c''4 d8~ \hideNoteHead d8 s4 |
    s2. |
    
    \barNumberCheck 33
    s2.*2 |
    c,4 d8~ \hideNoteHead d8 s4 |
    s4.
  }
  \repeat volta 2 {
    s4. |
    s2.*4 |
    
    \barNumberCheck 41
    s2.*3 |
    bf'4. s |
    s4. e |
    f4. f |
    s2.*2 |
    
    \barNumberCheck 49
    s2.*16 |
    
    \barNumberCheck 65
    s2.*2 |
    f,4 g8~ \hideNoteHead g s4 |
    s4.
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \partial 4. f'8( af f |
    df8 bf df)  c,-\slurShapeA ( c, c' |
    f,,4.) f'''8( af f |
    df8 bf df)  c,-\slurShapeA ( c, c' |
    f,,4.) f'''8( af f |
    df8 f df)  ef,,( ef' ef, |
    af,4.) f'''8( af f |
    df8 f df)  ef,,( ef' ef, |
    af,4.) \clef treble af'''8( c af |
    
    \barNumberCheck 9
    g8 bf g  f af f |
    e8 g e f4.)( |
    bf,4. df |
    c4.) e( |
    f4. df |
    ef!4. c |
    df4. b |
    c4.) \clef bass ef,-\slurShapeB ( |
    
    \barNumberCheck 17
    f4. af |
    g4. f |
    g4. af, |
    g4.) g'8-\slurShapeC ( d' f |
    a,8 d f \clef treble b, d f |
    c8 f af  d, f b |
    << 
      { \voiceThree c4.) s4 } 
      \new Voice { \voiceTwo ef,4 f8( g4) } 
    >>
    \clef bass \oneVoice g,8-. |
    c,4. g'8-\slurShapeC ( d' f |
    
    \barNumberCheck 25
    a,8 d f \clef treble b, d f |
    c8 f af  d, f b |
    << 
      { \voiceThree c4.) s4 } 
      \new Voice { \voiceTwo ef,4 f8( g4) } 
    >>
    \clef bass \oneVoice g,8-. |
    c8( d ef f4.) |
    ef8(\prall d c f4.) |
    ef8(\prall d c f4.) |
    e4( f8  g4 g,8) |
    \makeOctaves #1 {
      c,,8-. d-. ef-. f4.-> |
      
      \barNumberCheck 33
      ef8-. d-. c-. f4.-> |
      ef8-. d-. c-. f4.-> |
    }
    <ef ef'>4 <f f'>8-. \osp #'(0 . 2.5) g'4( g,8) |
    c,4.->
  }
  \repeat volta 2 {
    c''8( ef c |
    af8 c af)  bf,-\slurShapeE ( bf, bf' |
    ef,4.) c''8( ef c |
    af8 c af)  bf,-\slurShapeE ( bf, bf' |
    ef,4.) ef''8-\slurShapeF ( g ef |
    
    \barNumberCheck 41
    d8 f d  c ef c |
    bf8 d bf  af f' af, |
    g8 ef' g,  f d' bf |
    ef,4.) \clef treble ef'8( g bf |
    df,!8 f bf c,4. |
    f4.) \clef bass af,( |
    bf4. df |
    c4.) c,, |
    
    \barNumberCheck 49
    c4. c |
    c4. c |
    c4. c |
    c4. \clef treble c''8_( g' bf |
    df,!8 g bf  e, g bf |
    f8 bf df  g, bf e |
    <af, f'>4) bf8( c4) c,8-. |
    f,4. c'8_( g' bf |
    
    \barNumberCheck 57
    df,8 g bf  e, g bf |
    f8 bf df  g, bf e |
    <af, f'>4) bf8( c4) c,8-. |
    f8( g af bf4.) |
    af8(\prall g f bf4.) |
    af8(\prall g f bf4.) |
    \osp #'(1.5 . 0.5) af4( bf8 c4 c,8) |
    \makeOctaves #1 {
      \clef bass f,,-. g-. af-. bf4.-> 
      
      \barNumberCheck 65
      af8-. g-. f-. bf4.-> |
      af8-. g-. f-. bf4.-> |
    }
    <af af'>4 bf8( c4 c,8) |
    f4.->
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 4. s4.\f |
    s2.*7 |
    s4. s\p\< |
    
    \barNumberCheck 9
    s2. |
    s4.\! s\mf |
    s2. |
    s4. s\p |
    s2.*3 |
    s4. s\< |
    
    \barNumberCheck 17
    s4 s8\! s4.\> |
    s4 s8\! s4.\cresc |
    s2. |
    s4.-\tweak Y-offset #-3 \f s-\tweak Y-offset #-1.5 \p |
    s2.\cresc |
    s4. s\f |
    s2. |
    s4. s-\tweak Y-offset #-1.5 \p |
    
    \barNumberCheck 25
    s2.\cresc |
    s4. s\f |
    s2.*5 |
    s2.\ff |
    
    \barNumberCheck 33
    s2.*3 |
    s4.
  }
  \repeat volta 2 {
    s4.\f |
    s2.*3 |
    s4. s\p |
    
    \barNumberCheck 41
    s2.-\tweak Y-offset #1 \cresc |
    s2.*2 |
    s4.\f s\p |
    s4. s4\< s8\! |
    s4.\> s\f |
    s2. |
    s4. s\p |
    
    \barNumberCheck 49
    \override DynamicLineSpanner.Y-offset = #-0.5
    s4\< s8\! s4\> s8\! |
    s4\< s8\! s4.-\alterBroken Y-offset #'(0 -0.5) \> |
    s4 s8-\tweak Y-offset #-1 \f s4.-\tweak Y-offset #-3
      -\tweak extra-offset #'(0 . 0.5) ^\rall |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    s2. |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4. s\p |
    
    \barNumberCheck 57
    s2.\cresc |
    s4. s\f |
    s2.*5 |
    s2.-\tweak Y-offset #0 \ff |
    
    \barNumberCheck 65
    s2.*2 |
    s4 s8^\rall s4. |
    s4.
  }
}

pedal = {
  \repeat volta 2 {
    \partial 4. s4. |
    s4. s\sd |
    s4.-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud s\su |
    s4. s\sd |
    s4.-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud s\su |
    s4. s\sd |
    s4.-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud s\su |
    s4. s\sd |
    s4.-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud s\su |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.*3 |
    s4. s\sd |
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-0.75
      -\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s4. s\sd |
    
    \barNumberCheck 25
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-0.75
      -\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s2.*5 |
    
    \barNumberCheck 33
    s2.*3 |
    s4.
  }
  \repeat volta 2 {
    s4. |
    s4. s\sd |
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #2 \su |
    s4. s\sd |
    s4.-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #2 \su |
    
    \barNumberCheck 41
    s2.*8 |
    
    \barNumberCheck 49
    s2.*3 |
    s4. s\sd |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.-\tweak Y-offset #1 \su |
    s4. s\sd |
    
    \barNumberCheck 57
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.-\tweak Y-offset #1 \su |
    s2.*5 |
    
    \barNumberCheck 65
    s2.*3 |
    s4.
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Veloce" 4. = 144
    \partial 4. s4. |
    s2.*32 |
    
    \barNumberCheck 33
    s2.*2 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 132 s4 \tempo 4. = 120 s \tempo 4. = 112 s |
    \tempo 4. = 96 s4.
  }
  \repeat volta 2 {
    \tempo 4. = 144
    s4. |
    s2.*4 |
    
    \barNumberCheck 41
    s2.*8 |
    
    \barNumberCheck 49
    s2.*2 |
    s4. \tempo 4. = 116 s |
    \tempo 4. = 96 s4. \tempo 4. = 144 s |
    s2.*4 |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.*2 |
    \tag layout { s2. | s4. }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 132 s4 \tempo 4. = 120 s \tempo 4. = 112 s |
          \tempo 4. = 96 s4.
        }
        {
          \tempo 4. = 126 s4 \tempo 4. = 112 s \tempo 4. = 100 s |
          \tempo 4. = 40 s4.
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. s2.*4 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*4 \pageBreak
  
  % page 2
  s2.*4 \break
  s2.*4 \break
  s2.*4 s4. \break
  s4. s2.*4 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*5 \break
  s2.*4 \break
  s2.*5 \break
  s2.*4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
