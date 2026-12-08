%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in A minor"
  opus   = "K.382"
  source = "https://ks15.imslp.org/files/imglnks/usimg/1/1b/IMSLP914784-PMLP535132-E4613_17-19-Scarlatti_-_Keyboard_Sonatas,_Supp_30-45.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -2.5) (0 . 0) (0 . 1) (0 . -0.5)) \etc
slurShapeB = \shape #'(
                        ((-0.25 . -2.75) (0 . -1) (0 . 0) (0 . 0))
                        ((0 . -2.5) (0 . -2.5) (0.25 . -2.5) (0.25 . -2.5))
                      ) \etc
slurShapeC = \shape #'(
                        ((-0.25 . 2) (-0.25 . 1.5) (0 . 0.5) (0 . 0))
                        ((0 . 2) (0 . 2) (0.25 . 2) (0.25 . 2))
                      ) \etc
slurShapeD = \shape #'((0 . -2) (0 . -1) (0 . -0.5) (0 . 1.5)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0)) \etc
slurShapeF = \shape #'((0 . -2) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((-0.25 . -2.75) (0 . -1) (0 . 0) (0 . 0))
                        ((0 . -2) (0 . -2) (0.25 . -2) (0.25 . -2))
                      ) \etc
slurShapeH = \shape #'(
                        ((-0.25 . 2) (-0.25 . 1.5) (0 . 0.5) (0 . 0))
                        ((0 . 2) (0 . 2) (0.25 . 2) (0.25 . 2))
                      ) \etc
slurShapeI = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . -0.5)) \etc

%
% Music
%

global = {
  \time 2/2
  \key a \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    R1*2 |
    a'8( b c d  e fs gs a |
    b8 c d b  c a b gs |
    a2) r8 e( d b) |
    \appoggiatura { b8 } c2 r8 d( b gs) |
    \appoggiatura { gs8 } a2 r8 e'( d b) |
    \appoggiatura { b8 } c2 r8 d( b gs) |
    
    \barNumberCheck 9
    \appoggiatura { gs8 } a2  r8 e( f d |
    e8 b c gs  a) r r4 |
    R1 |
    r8 e''( b gs  e d' c b) |
    \appoggiatura { b8 } c2\prall r8 a'4( b8) |
    \appoggiatura { b8 } c2\prall r8 f,4( g8) |
    \appoggiatura { g8 } a2\prall r8 d,4( e8) |
    \appoggiatura { e8 } f2\prall r8 b,4( c8) |
    
    \barNumberCheck 17
    \appoggiatura { c8 } d2\prall r8 g( d f |
    e2)\prall r8 c'( g e |
    d2)\prall r8 g( d f |
    e2)\prall r8 g( c, g') |
    g4( a) r8 a( c, b') |
    b4( c)  r8 c-. c( e,) |
    d8( a') a( c,)  c( g') g( b,) |
    c2-\tag layout \prallprall -\tag midi \prall r8 e( g c,) |
    
    \barNumberCheck 25
    c4( d)  r8 g( f d) |
    d4( e)  r8 g-. g( g,) |
    g4( a)  r8 a'-. a( b) |
    b4( c)  r8 c-. c( e,) |
    d8( a') a( c,)  c( g') g( b,) |
    c8-\slurShapeA ( e g c  c,4-.) d-.\prall |
    e8-\slurShapeD( g c e  c,4-.) d-.\prall |
    e8-\slurShapeD ( g c e  c,4-.) d-.\prall |
    
    \barNumberCheck 33
    e8( g a, a')  a( g) g( b,) |
    c8( e a, a')  a( g) g( b,) |
    c8( e a, a')  g( c d, b') |
    c,8( e g c) c,2\prall |
  }
  \repeat volta 2 {
    r2 r8 <c e>4( <d f>8) |
    <e g>2 r8 <c e>4( <d f>8) |
    <e g>2 r8 <c e>4( <d f>8) |
    <e g>2 r8 <e g>( <d f> <cs e> |
    
    \barNumberCheck 41
    <d f>2) r8 q4( <e g>8) |
    <f a>2 r8 <d f>4( <e g>8) |
    <f a>2 r8 a4-\slurShapeE ( e8 |
    ds2)-\tag layout \prallprall -\tag midi \prall r8 <fs a>( <e g> <ds fs>) |
    <ds fs>4( <e g>)  r8 b'( e, d) |
    d4( c)  r8 c'( a g) |
    g4( f)  r8 d'( a c) |
    c4( b)  r8 d( g, f) |
    
    \barNumberCheck 49
    f4( e)  r8 c'( e, g) |
    g4( a)  r8 a( f e) |
    e4( d)  r8 d'( b a) |
    a4( gs)  r8 b( e, d) |
    d4( c)  r8 a'-. a( c,) |
    c4( b)  r8 b'-. b( d,) |
    d4( c)  r8 a'-. a( c,) |
    c4( b)  r8 b'-. b( d,) |
    
    \barNumberCheck 57
    d4( c)  r8 c'-. c( e,) |
    e4( f)  r8 d'-. d( gs,) |
    gs4( a)  r8 a-. a( c,) |
    b8( f') f( a,)  a( e') e( gs,) |
    a2-\tag layout \prallprall -\tag midi \prall  r8 c'-. c( e,) |
    e4( f)  r8 d'-. d( gs,) |
    gs4( a)  r8 a-. a( c,) |
    b8( f') f( a,)  a( e') e( gs,) |
    
    \barNumberCheck 65
    a8-\slurShapeF ( c e a  a,4-.) b-.\prall |
    c8-\slurShapeI ( e a c  a,4-.) b-.\prall |
    c8-\slurShapeI ( e a c  a,4-.) b-.\prall |
    c8-. a'( f d~  d8) b4_( gs8 |
    a8-.) a'( f d~  d8) b4( gs8 |
    a8-.) e( f a  c, e b gs') |
    a1-\tag layout \prallprall -\tag midi \prall |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    a,8( b c d  e fs gs a |
    b8 c d b  c a b gs |
    a2) c,( |
    d2 e) |
    a,8( c e a  c4-.) b |
    a,8( c e a  e'4-.) d |
    a,8( c e a  c4-.) b |
    a,8( c e a  e'4-.) d |
    
    \barNumberCheck 9
    c8( a c e  a) r r4 |
    r2 r8 e,_( f d |
    e8 b c gs  a e f4-.)\prall |
    e2. r4 |
    \clef treble a'8_( c e a  c4-.) b-. |
    \clef bass f,8( a c f  a4-.) g-. |
    d,8( f a d  f4-.) e-. |
    b,8( d f b  d4-.) c-. |
    
    \barNumberCheck 17
    g,8( b d g  g'4-.) g,,-. |
    c8( e g c \clef treble c'4-.) \clef bass c,,-. |
    g8( b d g  g'4-.) g,,-. |
    c,8( e g c  c'4-.) c,,-. |
    f8( a c f  f'4-.) f,,-. |
    e8( g c e  e'4-.) e,,-. |
    \osp #'(1.5 . 0) f4( f' g-.) g,-. |
    c8( e g c \clef treble c'4-.) \clef bass c,,-. |
    
    \barNumberCheck 25
    g8( b d g  g'4-.) g,,-. |
    c,8( e g c  c'4-.) c,,-. |
    f8( a c f  f'4-.) f,,-. |
    e8( g c e  e'4-.) e,,-. |
    \osp #'(1.5 . 0) f4( f' g-.) g,-. |
    c2
    << 
      { 
        \voiceTwo e4-\slurShapeB ( d |
        c2) e4( d |
        c2) e4( d |
        
        \barNumberCheck 33
        c4) f( 
      } 
      \new Voice {
        \voiceThree r8 c'4-\slurShapeC ( b8 |
        c2) r8 c4( b8 |
        c2) r8 c4( b8 |
        
        \barNumberCheck 33
        c2)
      } 
    >>
    \oneVoice g4 f |
    e4 f g f |
    e4 f g-.) g,-. |
    c,1 |
  }
  \repeat volta 2 {
    c'8( e g c  e4-.) d-. |
    c,8( e g c  e4-.) d-. |
    c,8( e g c  e4-.) bf,( |
    a8 cs e a  e'4-.) a,,-. |
    
    \barNumberCheck 41
    d8( f a d  f4-.) e-. |
    d,8( f a d  f4-.) e-. |
    d,8( f a d  f4-.) c,( |
    b8 ds fs b  fs'4-.) b,,-. |
    e8( g b e \clef treble e'4-.) \clef bass e,,-. |
    a,8( c e a  a'4-.) a,,-. |
    d8( f a d \clef treble d'4-.) \clef bass d,,-. |
    g,8( b d g  g'4-.) g,,-. |
    
    \barNumberCheck 49
    c8( e g c \clef treble c'4-.) \clef bass c,,-. |
    f,8( a c f  f'4-.) f,,-. |
    b8( d gs b \clef treble b'4-.) \clef bass b,,-. |
    e8( gs b e \clef treble e'4-.) \clef bass e,,-. |
    a,8( c e a  a'4-.) a,,-. |
    e8( gs b e  e'4-.) e,,-. |
    a8( c e a  a'4-.) a,,-. |
    e8( gs b e  e'4-.) e,,-. |
    
    \barNumberCheck 57
    a8( c e a  a'4-.) a,,-. |
    d,8( f a d  d'4-.) d,,-. |
    c8( e a c  c'4-.) c,,-. |
    d4( d' e-.) e,-. |
    a8( c e a  a'4-.) a,,-. |
    d,8( f a d  d'4-.) d,,-. |
    c8( e a c  c'4-.) c,,-. |
    d4( d' e-.) e,-. |
    
    \barNumberCheck 65
    a2 
    << 
      { 
        \voiceTwo c4( b |
        a2) c4-\slurShapeG ( b |
        a2) c4( b |
        a4) d(
      } 
      \new Voice {
        \voiceThree r8 a'4( gs8 |
        a2) r8 a4-\slurShapeH ( gs8 |
        a2) r8 a4( gs8 |
        a2)      
      } 
    >>
    \oneVoice e4 d |
    c4 d e d |
    c4 d e-.) e,-. |
    a,1 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1-\tweak Y-offset #1 \p-\tweak Y-offset #1.5 \< |
    s2-\tweak Y-offset #1.5 \> s4. s8\! |
    s2..-\tweak Y-offset #0.5 \< s8\! |
    s1-\tweak Y-offset #0 \f |
    s2 s8 s4.-\tweak extra-offset #'(0 . 0.5) \mf |
    s1*3 |
    
    \barNumberCheck 9
    s2 s8 s4.\cresc |
    s2 s8 s4.\f |
    s1 |
    s1\mf |
    \grace { s8\< } s2 s8 s4.\f |
    s2 s8 s4.-\tweak Y-offset #1 \mf |
    s1*2 |
    
    \barNumberCheck 17
    s1*2|
    a2 a8 a4.\mf 
    s2 s8 s4.\cresc |
    s1 |
    s1\f |
    s1 |
    s2 s8 s4.\p |
    
    \barNumberCheck 25
    s4-\tweak Y-offset #0.5 \> s2.\! |
    s4\> s4\! s8 s4.-\tweak Y-offset #-0.5 \cresc |
    s4\> s2.\! |
    s4\mf\> s2.\! |
    s1 |
    s1-\tweak Y-offset #-1 \f |
    s1*2 |
    
    \barNumberCheck 33
    s1 |
    s1\p\cresc |
    s1 |
    s1\f |
  }
  \repeat volta 2 {
    s1\mf |
    s1*2 |
    s1-\tweak Y-offset #0.5 \f |
    
    \barNumberCheck 41
    s2 s8 s4.-\tweak Y-offset #1 \mf |
    s1*3 |
    s4-\tweak Y-offset #1 \> s\! s8 s4.\cresc |
    s4\> s2.\! |
    s4\> s\! s8 s4.\f |
    s4\> s\! s8 s4.\mf |
    
    \barNumberCheck 49
    s4\> s\! s8 s4.\f |
    s4\> s\! s8 s4.\mf |
    s4\> s\! s8 s4.\f |
    s4\> s\! s8 s4.\mf |
    s4\> s2.\! |
    s4\> s2.\! |
    s4\> s2.\! |
    s4\> s\! s8 s4.\cresc |
    
    \barNumberCheck 57
    s4\> s2.\! |
    s4\> s\! s8 s4.\f |
    s4\> s\! s8 s4.\mf |
    s1 |
    s2\f s8 s4.\p |
    s4\> s\! s8 s4.\cresc |
    s4\> s2.\! |
    s1 |
    
    \barNumberCheck 65
    s1\f |
    s1*6 |
  }
}

pedal = {
  \repeat volta 2 {
    s1*4 |
    s2-\tweak Y-offset #-1 \sd s\su |
    s8 s4.-\tweak Y-offset #-1 \sd s2\su |
    s8 s4.-\tweak Y-offset #-1 \sd s2\su |
    s8 s4.-\tweak Y-offset #-1 \sd s2\su |
    
    \barNumberCheck 9
    s1*4 |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2\sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    
    \barNumberCheck 17
    s2\sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s1 |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    
    \barNumberCheck 25
    s2\sd s\su |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s1*4 |
    
    \barNumberCheck 33
    s1*4 |
  }
  \repeat volta 2 {
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    
    \barNumberCheck 41
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s2\sd s\su |
    s2\sd s\su |
    
    \barNumberCheck 49
    s2\sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s2\sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    
    \barNumberCheck 57
    s2-\tweak Y-offset #-1.5 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s1 |
    s2-\tweak Y-offset #-1 \sd s\su |
    s2-\tweak Y-offset #-0.5 \sd s\su |
    s2-\tweak Y-offset #-1 \sd s\su |
    s1 |
    
    \barNumberCheck 65
    s1*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 112
    s1*32 |
    
    \barNumberCheck 33
    s1*2 |
    \set Score.tempoHideNote = ##t
    s2. \tempo 2 = 104 s4 |
    \tempo 2 = 96 s4 \tempo 2 = 88 s \tempo 2 = 80 s2 |
  }
  \repeat volta 2 {
    \tempo 2 = 112
    s1*4 |
    
    \barNumberCheck 41
    s1*24 |
    
    \barNumberCheck 65
    s1*5 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 104 s \tempo 2 = 96 s \tempo 2 = 88 s |
          \tempo 2 = 80 s1 |
        }
        {
          s4 \tempo 2 = 100 s \tempo 2 = 88 s \tempo 2 = 76 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  \grace { s8 } s1*5 \break
  s1*5 \break
  \grace { s8 } s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*6 \break
  s1*5 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 3
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*5 \break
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
