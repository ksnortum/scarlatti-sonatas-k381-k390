%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.389"
  source = "https://ks15.imslp.org/files/imglnks/usimg/8/88/IMSLP914766-PMLP476195-E4553_5-6-Scarlatti_-_Keyboard_Sonatas,_L.481-500.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1.5))
                      ) \etc
slurShapeD = \shape #'((0.5 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1.75))
                      ) \etc
slurShapeF = \shape #'((0.5 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.7) (0.3 . 2.7) (0.3 . 2.7) (0.3 . 2.7))
                      ) \etc

moveTrillA = \tweak padding 0.25 \etc

%
% Music
%

global = {
  \time 3/4
  \key d \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    d'8( d') d2 |
    fs,8( fs') fs2 |
    a,8( a') a2 |
    \osp #'(-1 . -1) d,8( d' cs d, cs g~ |
    g4) fs8(\prall e) d4 |
    d8( d') d2 |
    fs,8( fs') fs2 |
    a,8( a') a2 |
    
    \barNumberCheck 9
    \osp #'(-1 . -1) d,8( d' cs d, cs g~ |
    g4) fs8(\prall e) d4 |
    cs''8( d) d2 |
    ds,8( e) e2 |
    as8( b) \acciaccatura { a } g( fs e d) |
    cs4.(-\tag layout \prallprall -\tag midi \prall b8 a4) |
    a'8-. a( a,) a( fs d) |
    a''8-. a( a,) a( fs d) |
    
    \barNumberCheck 17
    a''8-. a( a,) a( fs d |
    a2.) |
    d''8( b d,-.)\noBeam cs'4( e8 |
    d8 b e,-.)\noBeam cs'4( e8 |
    d8 b d,-.)\noBeam cs'4( e8 |
    d8 b e,-.)\noBeam cs'4( e8 |
    d8 b d,-.)\noBeam cs'4( e8 |
    d8 b gs) d( b' d, |
    
    \barNumberCheck 25
    cs'8 a e) \osp #'(-1.5 . 0) cs( a' cs, |
    fs4-.) \afterGrace 15/16 b,2(\trill { a16 b } |
    a2.) |
    d'8( b d,-.)\noBeam cs'4( e8 |
    d8 b e,-.)\noBeam cs'4( e8 |
    d8 b d,-.)\noBeam cs'4( e8 |
    d8 b e,-.)\noBeam cs'4( e8 |
    d8 b d,-.)\noBeam cs'4( e8 |
    
    \barNumberCheck 33
    d8 b gs) d( b' d, |
    cs'8 a e) cs-\slurShapeA ( a' cs, |
    fs4-.) \osp #'(-0.5 . 0) \afterGrace 15/16 b,2(\trill { a16 b } |
    a8-.) gs'( a ds,4 e8 |
    fs,8 d'! \afterGrace 15/16 b2-\insideSlur \trill { a16 b } |
    a8-.) \osp #'(0 . -0.5) gs'( a ds,4 e8 |
    fs,8 d'! \afterGrace 15/16 b2-\insideSlur \trill { a16 b } |
    a2.) |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    cs8( cs') cs2 |
    cs,8( cs') cs2 |
    cs,8\( cs' d, b' e, as |
    \grace { b16( } b8.)\trill as32 b\) \appoggiatura { b8 } cs2 |
    cs,8( cs') cs2 |
    cs,8( cs') cs2 |
    cs,8( cs') cs4.(\trill b16 cs |
    d8 a fs d) d'( cs |
    
    \barNumberCheck 49
    as8 b fs g ds e |
    as8 b) \acciaccatura { a } g-\slurShapeG ( fs e d |
    cs4.-\insideSlur -\tag layout \prallprall -\tag midi \prall b8 a4) |
    a'8-. a( a,) a( fs d) |
    a''8-. a( a,) a( fs d) |
    a''8-. a( a,) a( fs d |
    a2.) |
    \osp #'(0 . 2.5) g''8( e g,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    
    \barNumberCheck 57
    g8 e a,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    g8 e g,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    g8 e a,-.)\noBeam fs'4-\slurShapeC ( a8 |
    g8 e g,-.)\noBeam fs'4( a8 |
    g8 e cs) \osp #'(-1 . 0) a( g' a, |
    fs'8 a, a' d, d' d, |
    b'4-.) \afterGrace 15/16 e,2-\slurShapeD (\trill { d16 e } |
    d2.) |
    
    \barNumberCheck 65
    \osp #'(0 . 2.5) g8( e g,-.)\noBeam fs'4-\slurShapeE ( a8 |
    g8 e a,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    g8 e g,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    g8 e a,-.)\noBeam \osp #'(0 . 2.5) fs'4( a8 |
    g8 e g,-.)\noBeam fs'4( a8 |
    g8 e cs) a( g' a, |
    fs'8 a, a' d, d' d, |
    b'4-.) \afterGrace 15/16 e,2-\slurShapeF (\trill { d16 e } |
    
    \barNumberCheck 73
    d8-.) \osp #'(0 . -0.5) cs'( d gs,4 a8 |
    b,8 g'! \afterGrace 15/16 e2-\insideSlur \moveTrillA \trill { d16 e } |
    d8-.) cs'( d cs,4 d8 |
    b16 a g8) fs4\( \grace { e16( } \afterGrace 15/16 e4)\trill { d32 e } |
    d2.\) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    d,2( d'4) |
    d,2( d'4) |
    d,2( d'4) |
    \osp #'(-2.5 . 0) g4_( a a, |
    % Source has only a half note (no dot)
    d,2.) |
    d2( d'4) |
    d,2( d'4) |
    d,2( d'4) |
    
    \barNumberCheck 9
    \osp #'(-2.5 . 0) g4_( a a, |
    d,2.) |
    d'4( e fs |
    g2 g,4) |
    g'2_( g,4 |
    a2.) |
    a4. a'8( fs d |
    a4.) a'8( fs d |
    
    \barNumberCheck 17
    a4.) a'8( fs d |
    a,2.) |
    r4 \clef treble b'''( a |
    gs4 b a |
    gs4 b a |
    gs4 b a |
    gs4 b a |
    gs4) e( gs |
    
    \barNumberCheck 25
    a4) \clef bass cs,( a |
    d,4 e e, |
    a2.) |
    r4 \clef treble b''( a |
    gs4 b a |
    gs4 b a |
    gs4 b a |
    gs4 b a |
    
    \barNumberCheck 33
    gs4) e( gs |
    a4) \clef bass cs,-\slurShapeB ( a |
    d,4 e e,) |
    a'4( b cs |
    d4 e) e,-. |
    a,4( b cs |
    d4 e) e,-. |
    a2. |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    <a' e'>4 q q |
    <g! e'>4 q q |
    <fs e'>4( <fs d'> <fs cs'> |
    <fs b d>4) <fs cs'>2 |
    <fs e'>4 q q |
    <g e'>4 q q |
    <a e'>4 q q |
    <d, d'>4_( e fs |
    
    \barNumberCheck 49
    g2 g,4) |
    g'2_( g,4 |
    a2.) |
    a4. a'8-\slurShapeH ( fs d |
    a4.) a'8( fs d |
    a4.) a'8( fs d) |
    a,2. |
    r4 e'''( d |
    
    \barNumberCheck 57
    cs4 e d |
    cs4 e d |
    cs4 e d |
    cs4 e d |
    cs4) a( cs |
    d4) fs,( d |
    g4 a a, |
    d,2.) |
    
    \barNumberCheck 65
    r4 e''( d |
    cs4 e d |
    cs4 e d |
    cs4 e d |
    cs4 e d |
    cs4) a( cs |
    d4) fs,( d |
    g4 a a,) |
    
    \barNumberCheck 73
    d'4( e fs |
    g4 a) a,-. |
    \osp #'(0 . -0.5) d,4( e fs |
    g4 a a, |
    d,2.) |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\f |
    s2.*4 |
    s2.\p |
    s2.*2 |
    
    \barNumberCheck 9
    s2.*3 |
    s2.\cresc |
    s2. |
    s2.\mf |
    s2.\p |
    s2.\cresc |
    
    \barNumberCheck 17
    s2. |
    s2.-\tweak Y-offset #-2 \f |
    s2.\mf |
    s2.*5 |
    
    \barNumberCheck 25
    s2.*3 |
    s2.\p |
    s2.*4 |
    
    \barNumberCheck 33
    s2.*2 |
    s4 \afterGrace 15/16 s2\< { s16 s\! } |
    s2.\f |
    s2. |
    s8 s\p s2 |
    s2.*2 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s2.\p |
    s2.*2 |
    s4\< s4..\> s16\! |
    s2.\p |
    s2. |
    s2.\cresc |
    s2\f\> s4\mf |
    
    \barNumberCheck 49
    s2.*3 |
    s2.\p |
    s2.\cresc |
    s2. |
    s2.-\tweak Y-offset #-1.5 \f |
    s2.\mf |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.\p |
    s2.*6 |
    s4 \afterGrace 15/16 s2\< { s16 s\! } |
    
    \barNumberCheck 73
    s2.\f |
    s2. |
    s8 s-\tweak Y-offset #-1 \p s2 |
    s2.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 160
    s2.*32 |
    
    \barNumberCheck 33
    s2.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 144 s4 \tempo 4 = 132 s \tempo 4 = 120 s |
    \tempo 4 = 112 s2. |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \tempo 4 = 160
    s2.*32 |
    
    \barNumberCheck 73
    s2.*3 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 144 s4 \tempo 4 = 132 s \tempo 4 = 120 s |
          \tempo 4 = 112 s2. |
        }
        {
          \tempo 4 = 138 s4 \tempo 4 = 120 s \tempo 4 = 108 s |
          \tempo 4 = 80 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*7 \break
  s2.*7 \break
  s2.*7 \break
  s2.*7 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*6 \break
  s2.*7 \break
  s2.*6 \break
  s2.*6 \break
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
