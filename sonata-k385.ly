%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.385"
  source = "https://s9.imslp.org/files/imglnks/usimg/8/8b/IMSLP914924-PMLP535887-E4489_45-47-Scarlatti_-_Keyboard_Sonatas,_L.272-285.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((-1 . 2.25) (0 . 1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ) \etc
slurShapeB = \shape #'((-1 . 1.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((-1 . 1.75) (0 . 1) (0 . 0.5) (0 . 0)) \etc
slurShapeD = \shape #'((-1 . 1.75) (0 . 1.5) (0 . 1) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.4))
                        ((-0.3 . 0.3) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0.3) (0 . 0.3) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 2) (4 . 2) (3.5 . -5)) \etc
slurShapeM = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r8 e''( a) |
    g8-. f-. e-. |
    r8 e( a) |
    g8-. f-. e-. |
    a8( f) d-. |
    b4(\prall c8 |
    g8-.) \grace { g32( } f4)-\slurShapeF (\trill |
    e4.) |
    
    \barNumberCheck 9
    r8 e'( a) |
    g8-. f-. e-. |
    r8 e( a) |
    g8-. f-. e-. |
    a8( f) d-. |
    b4(\prall c8 |
    g8-.) \grace { g32( } f4)(\trill |
    \stemDown e8-.) c'16( d d e |
    
    \barNumberCheck 17
    \tuplet 3/2 { e16 f g } g8-.) \grace { f32-\slurShapeA ^\(( }
      \afterGrace 15/16 f8)\trill { e32 f } |
    e8-.\) c16( d d e |
    \tupletOff \tuplet 3/2 { e16 f g } g8-.)
      \grace { f32-\slurShapeB ^\(( } \afterGrace 15/16 f8)\trill
      { e32 f } |
    e8-.\) g,16( a a b |
    \tuplet 3/2 { b16 c d } d8-.) \grace { c32-\slurShapeC ^\(( }
      \afterGrace 15/16 c8)\trill { b32 c } |
    b8-.\) g16( a a b |
    \tuplet 3/2 { b16 c d } d8-.) \grace { c32-\slurShapeD ^\(( }
      \afterGrace 15/16 c8)\trill { b32 c } |
    \tuplet 3/2 { b16 g' e } d8-.\) d-. |
    
    \barNumberCheck 25
    \tuplet 3/2 { d16( a' e } d8-.) d-. |
    \tuplet 3/2 { d16( b' e, } d8-.) d-. |
    \tuplet 3/2 { d16( c' e, } d8-.) d-. |
    \tuplet 3/2 { d16( d' e, } d8-.) d-. |
    \osp #'(-1 . -1) e16( d' c b a g |
    fs8.-\tag layout \prallprall -\tag midi \prall e16 d8) |
    r8 \stemNeutral d,16-\slurShapeE ( e e fs |
    \tuplet 3/2 { fs16 g a) } a8-. g-. |
    
    \barNumberCheck 33
    r8 fs16( g g a |
    \tuplet 3/2 { \stemUp a16 b c } c8-.) b-. |
    r8 \stemNeutral fs'16( g g a |
    \tuplet 3/2 { a16 b c } c8-.) b-. |
    \tuplet 3/2 { c16( b a } g8-.) fs-.\prall |
    g4. |
    r8 \stemNeutral d,16( e e fs |
    \tuplet 3/2 { fs16 g a) } a8-. g-. |
    
    \barNumberCheck 41
    r8 fs16( g g a |
    \tuplet 3/2 { \stemUp a16 b c } c8-.) b-. |
    r8 \stemNeutral fs'16( g g a |
    \tuplet 3/2 { a16 b c } c8-.) b-. |
    \tuplet 3/2 { c16( b a } g8-.) fs-.\prall |
    g4. |
    r8 b,,16( g) e'8-. |
    d8-. c(-\tag layout \prallprall -\tag midi \prall b) |
    
    \barNumberCheck 49
    r8 b16( g) e'8-. |
    d8-. c(-\tag layout \prallprall -\tag midi \prall b) |
    r8 b''16( g e'8-.) |
    d8-. c-. b-. |
    r8 b16( g e'8-.) |
    d8-. c-. b-. |
    \tuplet 3/2 { c16( b a } g8-.) fs-.\prall |
    g8( d) e-. |
    
    \barNumberCheck 57
    \acciaccatura { d8 } \tuplet 3/2 { c16-\slurShapeG ( b a }
      g8-.) fs-.\prall |
    g8( d) e-. |
    \acciaccatura { d8 } \tuplet 3/2 { c16-\slurShapeH ( b a }
      g8-.) fs-.\prall |
    g4.-> |
  }
  \repeat volta 2 {
    r8 b'( e) |
    d8-. c-. b-. |
    g'8-. g,( c) |
    b8-. c-. d-. |
    
    \barNumberCheck 65
    g8-. g,( e') |
    d8-. c-. b-. |
    g'8-. g,( bf) |
    a8-. g-. f-. |
    a'8-. g4-\slurShapeI (~ |
    \tuplet 3/2 { g16 d e } d8-.) f-\slurShapeJ (~ |
    f8 e) d(~ |
    \tuplet 3/2 { d16 cs b) } a8-. a'( |
    
    \barNumberCheck 73
    bf8-.) cs4->( |
    d8) gs,4->( |
    a8) e4->( |
    f8) d16( e e f |
    f8-.) d16( e e f |
    \tuplet 3/2 { f16 g a } a8-.) g-. |
    r8 c,16( d d e |
    \tuplet 3/2 { e16 f g } g8-.) f-. |
    
    \barNumberCheck 81
    e8-. c16-\slurShapeK ( d d e |
    \tuplet 3/2 { e16[ f g] } f e d c |
    b8.-\insideSlur -\tag layout \prallprall -\tag midi \prall
      a16 g8) |
    r8 g16( a a b |
    \tuplet 3/2 { b16 c d } d8-.) c-. |
    r8 b16( c c d |
    \tuplet 3/2 { d16 e f } f8-.) e-. |
    r8 b'16( c c d |
    
    \barNumberCheck 89
    \tuplet 3/2 { d16 e f } f8-.) e-. |
    d8( c) b-.\prall |
    c4. |
    r8 g,16( a a b |
    \tuplet 3/2 { b16 c d } d8-.) c-. |
    r8 b16( c c d |
    \tuplet 3/2 { d16 e f } f8-.) e-. |
    r8 b'16( c c d |
    
    \barNumberCheck 97
    \tuplet 3/2 { d16 e f } f8-.) e-. |
    d8( c) b-.\prall |
    c16-\slurShapeL ( g e c g e |
    << 
      { \staffDown c g e c g e) | }
      \new Voice { R4. } 
    >>
    \staffUp r8 e''16( c a'8-.) |
    g8-. f(\prall e) |
    r8 e16( c a'8-.) |
    g8-. f(\prall e) |
    
    \barNumberCheck 105
    r8 e'16( c a'8-.) |
    g8-. f-. e-. |
    r8 e16( c a'8-.) |
    g8-. f-. e-. |
    \acciaccatura { g8 } \tuplet 3/2 { f16( e d } c8-.) b-.\prall |
    <c c'>-.-> g'-. a-. |
    \acciaccatura { g8 } \tuplet 3/2 { f16( e d } c8-.) b-. |
    c8( g) a-. |
    
    \barNumberCheck 113
    \acciaccatura { g8 } \tuplet 3/2 { f16-\slurShapeM ( e d }
      c8-.) b-. |
    c4.-> |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s4.*4 |
    \voiceThree \osp #'(-0.5 . 1) f4( f'8~ |
    f8 d e~ |
    e8 d b |
    \oneVoice c8-.) c,-. c,-. |
    
    \barNumberCheck 9
    s4.*4 |
    \voiceThree \osp #'(-0.5 . 0) f'4( f'8~ |
    f8 d e~ |
    e8 d b) |
    s4. |
    
    \barNumberCheck 17
    s4.*16 |
    
    \barNumberCheck 33
    s4.*2 |
    r8 \osp #'(0 . 1) a( g~ |
    \hideNoteHead g8 \hideNoteHead fs) s |
    s4.*4 |
    
    \barNumberCheck 41
    s4.*2 |
    r8 \osp #'(0 . 1) a( g~ |
    \hideNoteHead g8 \hideNoteHead fs) s |
    s4.*4 |
    
    \barNumberCheck 49
    s4.*8 |
    
    \barNumberCheck 57
    s4.*4 |
  }
  \repeat volta 2 {
    s4.*3 |
    d'8-. c-. b-. |
    
    \barNumberCheck 65
    s4.*5 |
    \hideNoteHead \osp #'(0 . -3) d,4( s8 |
    g'4 f8 |
    \hideNoteHead e4) s8 |
    
    \barNumberCheck 73
    s4.*8 |
    
    \barNumberCheck 81
    s4.*7 |
    r8 \osp #'(-0.5 . 0) d8( c~ |
    
    \barNumberCheck 89
    c8 b-.) c-. |
    s4.*6 |
    r8 \osp #'(-0.5 . 0) d8( c~ |
    
    \barNumberCheck 97
    c8 b-.) c-. |
    s4.*7 |
    
    \barNumberCheck 105
    s4.*8 |
    
    \barNumberCheck 113
    s4.*2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    c,8-.\noBeam c''( f) |
    e8-. d-. c-. |
    c,,8-.\noBeam c''( f) |
    e8-. d-. c-. |
    \voiceTwo f,4. |
    g4. |
    g4. |
    s4. |
    
    \barNumberCheck 9
    \oneVoice \osp #'(3 . 0) c,4->( f'8) |
    e8-. d-. c-. |
    c,,8-.\noBeam c''( f) |
    e8-. d-. c-. |
    \voiceTwo f,4. |
    g4. |
    g4. |
    \oneVoice c,8-. e'( d |
    
    \barNumberCheck 17
    c8)\noBeam g,-. g( |
    c,8-.)\noBeam e''( d |
    c8)\noBeam g,-. g( |
    c,8-.)\noBeam b''( a |
    g8)\noBeam d,-. d( |
    g,8-.)\noBeam b''( a |
    g8)\noBeam d,-. d( |
    g8-.)\noBeam <g' d'>-. q-. |
    
    \barNumberCheck 25
    \addStaccato {
      <fs c' d>8 q q |
      <g d'>8 q q |
      <a c d>8 q q |
      <b d>8 q q |
    }
    c8( c,) c-. |
    d8( d,4) |
    d'4( c'8) |
    <d, c'>8( <d a'>-.) <d b'>-. |
    
    \barNumberCheck 33
    <d c'>8-. q( <d b'> |
    <d a'>8 <d fs>-.) <d g>-. |
    \voiceTwo \osp #'(1 . 0) c4( b8 |
    \oneVoice <g g'>8) <a fs'>-. <g g'>-. |
    c8( d-.) d,-. |
    g16(\sd b d g b d) |
    d,4(\su c'8) |
    <d, c'>8( <d a'>-.) <d b'>-. |
    
    \barNumberCheck 41
    <d c'>8-. q( <d b'> |
    <d a'>8 <d fs>-.) <d g>-. |
    \voiceTwo \osp #'(1 . 0) c4( b8 |
    \oneVoice <g g'>8) <a fs'>-. <g g'>-. |
    c8( d-.) d,-. |
    g16(\sd b d g b d) |
    g,,8-.\su b16( g) e'8-. |
    d8-. c(-\tag layout \prallprall -\tag midi \prall b) |
    
    \barNumberCheck 49
    g8-. b16( g) e'8-. |
    d8-. c(-\tag layout \prallprall -\tag midi \prall b) |
    g8-.\noBeam \clef treble g''( c) |
    b8-. a-. g-. |
    \clef bass g,,8-.\noBeam \clef treble g''( c) |
    b8-. a-. g-. |
    \clef bass c,8( d-.) c-. |
    b8( b,) c-. |
    
    \barNumberCheck 57
    c8( d-.) c-. |
    b8( b,) c-. |
    c8( d-.) d-. |
    g,4.-> |
  }
  \repeat volta 2 {
    g'8-. g'( c) |
    b8-. a-. g-. |
    g,8-. g'( e') |
    \voiceTwo g,4. |
    
    \barNumberCheck 65
    \oneVoice \osp #'(3 . 0) g,4( c'8) |
    b8-. a-. g-. |
    c,,4.( |
    f4.) |
    <f' f'>8-. <g e'>( <a cs> |
    \osp #'(0.5 . 0.5) <bf d>4)_( <f d'>8 |
    \voiceTwo g4. |
    \oneVoice <a e'>4) \osp #'(3 . 0) a,8( |
    
    \barNumberCheck 73
    g'4) e'8( |
    f,4 d'8 |
    cs,4) a'8( |
    d,8-.) f'( e) |
    d,8-. f'( e |
    d8 c-.) b-. |
    c8-. e( d |
    c8)\noBeam g,-. g-. |
    
    \barNumberCheck 81
    c,8-.\noBeam e''( d |
    c8) a-. f-. |
    \osp #'(0 . 3) g8( g,4) |
    g'4( f'8) |
    <g, f'>8( <g d'>-.) <g e'>-. |
    <g f'>-. q( <g e'> |
    <g d'>8 <g b>-.) <g c>-. |
    \voiceTwo f4( e8 |
    
    \barNumberCheck 89
    d4) c8-. |
    \oneVoice f8( g) g,-. |
    c16( e g c e g) |
    g,4( f'8) |
    <g, f'>8( < g d'>-.) <g e'>-. |
    <g f'>8-. q( <g e'> |
    <g d'>8 <g b>-.) <g c>-. |
    \voiceTwo f4( e8 |
    
    \barNumberCheck 97
    d4) c8-. |
    \oneVoice f8( g) g,-. |
    c4.->\sd |
    s4. |
    c,8\su e'16( c a'8-.) |
    g8-. f(\prall e) |
    c,8 e'16( c a'8-.) |
    g8-. f(\prall e) |
    
    \barNumberCheck 105
    c,8-.\noBeam c''( f) |
    e8-. d-. c-. |
    c,,8-.\noBeam c''( f) |
    e8-. d-. c-. |
    <f, f'>8( <g e'>-.) <g d'>-. |
    c8-.-> e,-. f-. |
    f8( g-.) f-. |
    e8( e,) f-. |
    
    \barNumberCheck 113
    f8( g-.) g,-. |
    c4.-> |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #-5.5
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 9
    s4.\p |
    s4.*5 |
    s8 s4-\tweak Y-offset #2 \cresc |
    s8-\tweak Y-offset #-1.5 \f s16\p s8.\cresc |
    
    \barNumberCheck 17
    s4 s8\f |
    s8 s16-\tweak Y-offset #0.5 \p s8.-\tweak Y-offset #1 \cresc |
    s4 s8\f |
    s8 s16\p s8.\cresc |
    s4 s8\f |
    s8 s16\p s8.\cresc |
    s4 s8\f |
    \tuplet 3/2 { s8\> s16\p } s4 |
    
    \barNumberCheck 25
    \override DynamicLineSpanner.Y-offset = #0.5
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4. |
    s4.\p |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    
    \barNumberCheck 33
    s4.\cresc |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    s4.\mf |
    \tuplet 3/2 { s8-\tweak Y-offset #1 \< s16\! }
      s8-\tweak Y-offset #1 \> s\! |
    s4.\f |
    s4\> s16 s\! |
    s4.\p |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    
    \barNumberCheck 41
    s4.\cresc |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    s4.\mf |
    \tuplet 3/2 { s8-\tweak Y-offset #1 \< s16\! }
      s8-\tweak Y-offset #1 \> s\! |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 49
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s8 s4\p |
    s4. |
    s4.-\tweak Y-offset #0 \f |
    s4. |
    
    \barNumberCheck 57
    s4.*4 |
  }
  \repeat volta 2 {
    s4.\p |
    s4. |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 65
    s4.*2 |
    s4.\f |
    s4.*5 |
    
    \barNumberCheck 73
    s4.*3 |
    \override DynamicLineSpanner.Y-offset = #-4.5
    s8 s16\p s8.\cresc |
    s4. |
    s8 s\f\> s\! |
    s8\p s4\cresc |
    s8 s\f\> s\! |
    
    \barNumberCheck 81
    s8\p s4\cresc |
    s8\< s4\! |
    s4\> s8\! |
    s4.\p |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    s4.\cresc |
    s4.|
    s4.\mf |
    
    \barNumberCheck 89
    \tuplet 3/2 { s8-\tweak Y-offset #1 \< s16\! }
      s8-\tweak Y-offset #1 \> s\! |
    s4.\f |
    s4\> s16 s\! |
    s4.\p |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    s4.\cresc |
    \tuplet 3/2 { s8\< s16\! } s8\> s\! |
    s4.\mf |
    
    \barNumberCheck 97
    \tuplet 3/2 { s8-\tweak Y-offset #1 \< s16\! }
      s8-\tweak Y-offset #1 \> s\! |
    s4.\f |
    s4.*4 |
    s4.\p |
    s4. |
    
    \barNumberCheck 105
    s4.\f |
    s4. |
    s4.\p |
    s4.\cresc |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 113
    s4.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 80
    s4.*56 |
    
    \barNumberCheck 57
    s4.*2 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
    \tempo 4. = 56 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4.*4 |
    
    \barNumberCheck 65
    s4.*48 |
    
    \barNumberCheck 113
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
          \tempo 4. = 56 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 30 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*9 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*9 \break
  s4.*8 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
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
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
