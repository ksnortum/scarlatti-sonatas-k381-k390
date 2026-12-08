%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in E major"
  opus   = "K.381"
  source = "https://s9.imslp.org/files/imglnks/usimg/7/75/IMSLP914935-PMLP534919-E4485_20-23-Scarlatti_-_Keyboard_Sonatas,_L.221-232.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0.3) (0 . 0.3)) \etc
slurShapeD = \shape #'((0 . -0.2) (0 . -0.2) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (1 . 1) (0 . -2)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.2) (0 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . -1) (-2 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . -2) (0 . 3) (0 . -2)) \etc

%
% Music
%

global = {
  \time 3/8
  \key e \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    <e'' e'>4.-> |
    q16( ds' cs b a gs |
    fs16 e ds e fs ds) |
    <e e'>4.-> |
    q16-\slurShapeA ( ds' cs b a gs |
    fs16 e ds e fs ds |
    e16 ds cs b a gs |
    fs16 e ds e fs ds) |
    
    \barNumberCheck 9
    \appoggiatura { ds8 } e4. |
    gs'16( e b b' a fs |
    gs8 e) ds-. |
    gs16( e b b' a fs |
    gs8 e) ds-. |
    gs16-\slurShapeB ( e fs ds e cs |
    ds16 b cs fs e cs |
    ds8 b) as-. |
    
    \barNumberCheck 17
    ds16( b fs fs' e cs |
    ds8 b) as-. |
    b16( ds cs fs b, es |
    cs16 fs cs gs' cs, as' |
    cs,16 b' cs, as' cs, b') |
    as8.-\slurShapeC (\prall gs16 fs e! |
    <ds fs>4.)-\slurShapeD ( |
    <e gs>4.~ |
    
    \barNumberCheck 25
    \override Parentheses.font-size = #-3
    <\parenthesize e gs>8) cs'-. e,-. |
    ds16( cs b as b8-.) |
    <ds fs>4.-\slurShapeF ( |
    <e gs>4.~ |
    <\parenthesize e gs>8) cs'-. e,-. |
    b'16( as gs fs e ds |
    gs16 fs e ds cs b |
    as16 gs fs e ds cs |
    
    \barNumberCheck 33
    ds16 fs b, es cs fs |
    cs16 gs' cs, as' cs, b' |
    cs,16 as' cs, b' cs, as' |
    cs,16 b' cs, as' cs, b') |
    as8.(\prall gs16 fs8) |
    <as cs>8( <b ds> <cs e> |
    <b ds>8 cs16 b <as cs>8) |
    \hideNoteHead cs8( s4 |
    
    \barNumberCheck 41
    s4 \voiceOne cs16 fs) |
    fs4 gs16( as) |
    as4 \osp #'(0 . -2) b16( fs |
    \oneVoice gs16 e ds cs b as |
    b16 cs d e fs g) |
    <as, cs>8-\slurShapeG ( <b d> <cs e> |
    <b d>8 cs16 b <as cs>8) |
    \hideNoteHead \osp #'(-2 . 0) cs8( s4 |
    
    \barNumberCheck 49
    s4 \voiceOne cs16 fs) |
    fs4 g16( as) |
    as4 \osp #'(0 . -2) b16( fs |
    \oneVoice g16 e d cs b as) |
    b'4. |
    ds!4. |
    ds4. |
    ds16( cs b as gs fs |
    
    \barNumberCheck 57
    e16 ds cs b as cs) |
    b'4. |
    ds4. |
    ds4. |
    ds16( cs b as gs fs |
    e16 ds cs b as e' |
    ds16 cs b as gs fs |
    e16 ds cs b as cs |
    
    \barNumberCheck 65
    b4.) |
  }
  \repeat volta 2 {
    r8 fs''( ds) |
    r8 fs( ds) |
    r8 fs( ds) |
    r8 fs( ds |
    bs8 ds fs |
    a8 gs ds) |
    ds8( e4) |
    
    \barNumberCheck 73
    e8( g b, |
    as8 cs e |
    g8 fs cs) |
    cs8( d4) |
    b'8-\slurShapeI ( d fs, |
    es8 gs! b |
    d8 cs gs) |
    gs8( a4) |
    
    \barNumberCheck 81
    cs8( a fs) |
    fs8( gs4) |
    gs4. |
    gs4. |
    gs8( b gs) |
    gs8 ( fss4) |
    fss8( as cs |
    b8 gs4) |
    
    \barNumberCheck 89
    b8-\slurShapeI ( d fs, |
    es8 gs b |
    d8 cs gs) |
    gs8( a4) |
    cs8( a fs |
    ds8 fs a |
    cs8 a fs |
    gs8) e'-. cs-. |
    
    \barNumberCheck 97
    \addStaccato {
      a8 fs b |
      gs8 b gs |
      e8 cs a |
      fs8 b fs |
      gs8 b gs |
    }
    e8-. a-. cs(~ |
    cs8 b) fs-. |
    gs16-\slurShapeK ( e a fs b gs |
    
    \barNumberCheck 105
    cs16 a ds b e cs |
    fs16 ds b fs \staffDown ds[ b]) |
    \staffUp <ds' fs>8( <e gs> <fs a> |
    <e gs>8 fs16 e <ds fs>8) |
    \hideNoteHead \osp #'(-2 . 0) fs8( s4 |
    s4 \voiceOne fs16 b) |
    b4 cs16( ds) |
    ds4 \osp #'(0 . -1.5) e16( b |
    
    \barNumberCheck 113
    \oneVoice cs16 a gs fs e ds |
    e fs g a b c) |
    <ds, fs>8( <e g> <fs a> |
    <e g>8 fs16 e <ds fs>8) |
    \hideNoteHead \osp #'(-2 . 0) fs8( s4 |
    s4 \voiceOne fs16 b) |
    b4 c16( ds) |
    ds4 \osp #'(0 . -1) e16( b |
    
    \barNumberCheck 121
    \oneVoice c16 a g fs e ds) |
    e'4. |
    e4. |
    e4. |
    e16( ds cs b a gs |
    fs16 e ds e fs ds) |
    e'4. |
    e4. |
    
    \barNumberCheck 129
    e4. |
    e16( ds cs b a gs |
    fs16 e ds e fs ds |
    e16 ds cs b a gs |
    fs16 e ds e fs ds
    e4.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*32 |
    
    \barNumberCheck 33
    s4.*7 |
    <as' cs>8 <b ds> <cs e> |
    
    \barNumberCheck 41
    \voiceFour <b ds>8 cs16 b as8 |
    % First beat, source does not have the rest
    g4\rest b8~ |
    b4. |
    s4.*4 |
    \oneVoice <as cs>8 <b d> <cs e> |
    
    \barNumberCheck 49
    \voiceFour <b d>8 cs16 b as8 |
    % First beat, source does not have the rest
    g4\rest b8~ |
    b4. |
    s4.*5 |
    
    \barNumberCheck 57
    s4.*8 |
    
    \barNumberCheck 65
    s4. |
  }
  \repeat volta 2 {
    s4.*7 |
    
    \barNumberCheck 73
    s4.*32 |
    
    \barNumberCheck 105
    s4. |
    s4 \oneVoice r8 |
    s4.*2 |
    <ds fs>8 <e gs> <fs a> |
    \voiceFour <e gs>8 fs16 e ds8 |
    b4\rest e8~ |
    e4. |
    
    \barNumberCheck 113
    s4.*4 |
    <ds fs>8 <e g> <fs a> |
    <e g>8 fs16 e ds8 |
    b4\rest e8~ |
    e4. |
    
    \barNumberCheck 121
    s4.*8 |
    
    \barNumberCheck 129
    s4.*6 |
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
    e,16( gs b e gs b |
    \addStaccato {
      \clef treble e8) fs gs
      a8 b b, |
    }
    \clef bass e,,16( gs b e gs b |
    \addStaccato {
      \clef treble e8) fs gs
      a8 b b, |
      \clef bass e, fs gs |
      a8 b b, |
    }
    
    \barNumberCheck 9
    e,4.-> |
    e''4( ds8) |
    e16( b e gs fs b, |
    e4 ds8) |
    e16( b e gs fs b, |
    \addStaccato {
      e8) ds cs |
      b8 as fs |
    }
    b16( fs b ds cs fs, |
    
    \barNumberCheck 17
    b4 as8) |
    \osp #'(-0.5 . 0) b16( fs b ds cs fs, |
    \addStaccato {
      b8) as gs |
      fs <es cs'>( <fs cs'> |
      <es cs'>8 <fs cs'> <es cs'>) |
    }
    \osp #'(0 . -2) fs,8_( fs'4) |
    r16 fs'16-\slurShapeE ( ds fs b, ds |
    gs,16 b e, gs cs, e |
    
    \barNumberCheck 25
    as,16 cs fs, gs as fs |
    b,4.) |
    r16 fs'''16( ds fs b, ds |
    gs,16 b e, gs cs, e |
    as,16 cs fs, gs as fs |
    \addStaccato {
      b8) cs ds |
      e8 fs gs |
      fs8 gs as |
      
      \barNumberCheck 33
      b8 gs as |
      es8 fs es |
      fs8 es fs |
      es8 fs es
    }
    \osp #'(0 . 3) fs8( fs,4) |
    r16 fs''( ds b gs' e |
    fs4 fs,8) |
    r16 fs'( ds b gs' e |
    
    \barNumberCheck 41
    fs4 fs,8) |
    r16 ds'( e ds e8) |
    r16 cs( ds cs ds8 |
    e8-.) fs-. fs,-. |
    b,4.-> |
    r16 fs''( d b g' e |
    fs4 fs,8) |
    r16 fs'( d b g' e |
    
    \barNumberCheck 49
    fs4 fs,8) |
    r16 ds'!( e ds e8) |
    r16 cs( d cs d8 |
    e8-.) fs-. fs,-. |
    \clef treble b16( b' fs b ds,! fs) |
    \clef bass \osp #'(1 . 0) b,,( b' fs b ds, fs) |
    b,,( b' fs b ds, fs |
    \addStaccato {
      <b, b'>8) cs' ds |
      
      \barNumberCheck 57
      e8 fs fs, |
    }
    \clef treble b'16( b' fs b ds, fs) |
    \clef bass \osp #'(1 . 0) b,,( b' fs b ds, fs) |
    b,,( b' fs b ds, fs |
    \addStaccato {
      <b, b'>8) cs' ds |
      e8 fs fs, |
      b8 cs ds |
      e8 fs fs, |
    }
    
    \barNumberCheck 65
    b,4.-> |
  }
  \repeat volta 2 {
    b''16-\slurShapeH ( fs' ds fs ds fs |
    b,16 fs' ds fs ds fs |
    a,16 fs' ds fs ds fs |
    a,16 fs' ds fs ds fs |
    gs,16 fs' ds fs ds fs |
    gs, fs' bs, fs' bs, fs' |
    gs,16 e' cs e cs e |
    
    \barNumberCheck 73
    g, e' b e b e |
    fs,16 e' cs e cs e |
    fs,16 e' as, e' as, e' |
    \clef treble b16) b'( fs b fs b |
    d,16 b' fs b fs b |
    cs,16 b' gs! b gs b |
    cs,16 b' es, b' es, b' |
    cs, a' fs a fs a |
    
    \barNumberCheck 81
    cs, a' fs a fs a |
    cs,16 b' gs b gs b |
    cs,16 b' gs b gs b |
    css,16 b' gs b gs b |
    css,16 b' gs b gs b |
    ds,16 ds' as ds as ds |
    ds,16 ds' as ds as ds |
    ds,16 b' gs b gs b |
    
    \barNumberCheck 89
    d,16 b' fs b fs b |
    cs,16 b' gs b gs b |
    cs,16 b' es, b' es, b' |
    cs,16 a' fs a fs a |
    cs,16 a' fs a fs a |
    b,16 a' fs a fs a |
    b,16 a' ds, a' ds, a' |
    e16) e'-\slurShapeJ _( cs e a, cs |
    
    \barNumberCheck 97
    fs,16 a ds, fs b, ds |
    e16 b' gs b e, gs |
    \clef bass cs,16 e a, cs fs, a |
    ds,16 fs b, b' ds, b' |
    e,16 b' gs b e, gs |
    cs,16 e a, cs fs, a |
    ds,16 fs b, b' ds, b' |
    \addStaccato {
      e,8) fs gs |
      
      \barNumberCheck 105
      a8 b cs |
    }
    b4-> s8 |
    \clef treble r16 b''( gs e cs' a |
    b4 b,8) |
    r16 b'( gs e cs' a |
    b4 b,8) |
    r16 gs'( a gs a8) |
    r16 fs( gs fs gs8 |
    
    \barNumberCheck 113
    a8 b-.) b,-. |
    \clef bass e,4. |
    \clef treble r16 b''( g e c' a |
    b4 b,8) |
    r16 b'( g e c' a |
    b4 b,8) |
    r16 gs'!( a gs a8) |
    r16 fs( g fs g8 |
    
    \barNumberCheck 121
    a8 b-.) b,-. |
    e16( e' b e gs,! b) |
    \clef bass \osp #'(1 . 0) e,,16( e' b e gs, b) |
    e,,16( e' b e gs, b |
    \addStaccato {
      e,8) fs gs |
      a8 b cs |
    }
    \clef treble e'16( e' b e gs, b) |
    \clef bass \osp #'(1 . 0) e,,16( e' b e gs, b) |
    
    \barNumberCheck 129
    e,,16( e' b e gs, b |
    \addStaccato {
      <e, e'>8) fs' gs |
      a8 b b, |
      <e, e'>8 fs gs |
      a8 b b, |
    }
    e4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 9
    s4. |
    s4.\p |
    s4.*3 |
    s4.\cresc |
    s4. |
    s4.\mf |
    
    \barNumberCheck 17
    s4.*3 |
    s4.\cresc |
    s4. |
    s4-\tweak Y-offset #-1.5 \f-\tweak Y-offset #-1 \> s16 s\! |
    s4.-\tweak Y-offset #-1.5 \p |
    s4.\cresc |
    
    \barNumberCheck 25
    s8 s4\f |
    s4-\tweak Y-offset #-1.5 \> s8\! |
    s4.\p |
    s4.\cresc |
    s8 s4-\tweak Y-offset #0.5 \f |
    s4.*3 |
    
    \barNumberCheck 33
    s8 s4\p\cresc |
    s4.*3 |
    s4\f\> s8\! |
    s4.\p |
    s4.*2 |
    
    \barNumberCheck 41
    s4 s8\< |
    s16 s\cresc s4 |
    s4 s8-\tweak Y-offset #1 \mf |
    s4.*2 |
    s4.\p |
    s4.*2 |
    
    \barNumberCheck 49
    s4 s8\< |
    s16 s\cresc s4 |
    s4 s8-\tweak Y-offset #0.5 \mf |
    s4. |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 57
    s4. |
    s4.\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 65
    s4. |
  }
  \repeat volta 2 {
    s4.-\tweak Y-offset #-1 \p |
    s4.*3 |
    s4\< s16 s\! |
    s4\> s16 s\! |
    s8\> s4\! |
    
    \barNumberCheck 73
    s4. |
    s4\< s16 s\! |
    s4\> s16 s\! |
    s8\> s4\! |
    s4.-\tweak Y-offset #-1 \mf |
    s4.*3 |
    
    \barNumberCheck 81
    \override DynamicLineSpanner.Y-offset = #1
    s4.\p |
    s4. |
    s4.\cresc |
    s4. |
    s4.\mf |
    s8\> s4\! |
    s4.\p |
    s4. |
    
    \barNumberCheck 89
    s4.\mf |
    s4\< s16 s\! |
    s4\> s16 s\! |
    s8\> s4\! |
    s4.\mf |
    s4.*2 |
    s4.\f |
    
    \barNumberCheck 97
    s4.*7 |
    \override DynamicLineSpanner.Y-offset = #0
    s4.\p\cresc |
    
    \barNumberCheck 105
    s4. |
    s4.\f |
    s4.\p |
    s4.*2 |
    s4 s16\< s\! |
    s4.\cresc |
    s4 s8\f |
    
    \barNumberCheck 113
    s4. |
    s4\> s16 s\! |
    s4.\p |
    s4.*2 |
    s4 s16\< s\! |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 121
    s4. |
    \override DynamicLineSpanner.Y-offset = #1
    s4.\f |
    s4.*4 |
    s4.\p |
    s4.\cresc |
    
    \barNumberCheck 129
    s4. |
    s4.-\tweak Y-offset #-1.5 \f |
    s4.*4 |
  }
}

pedal = {
  \repeat volta 2 {
    s4.\sd |
    s4.\su |
    s4. |
    s4.\sd |
    s4.\su |
    s4.*3 |
    
    \barNumberCheck 9
    s4.*40 |
    
    \barNumberCheck 49
    s4.*4 |
    s4.\sd |
    s4.*2 |
    s16 s\su s4 |
    
    \barNumberCheck 57
    s4. |
    s4.\sd |
    s4.*2 |
    s16 s-\tweak Y-offset #-1 \su s4 |
    s4.*3 |
    
    \barNumberCheck 65
    s4. |
  }
  \repeat volta 2 {
    s4.*7 |
    
    \barNumberCheck 73
    s4.*48 |
    
    \barNumberCheck 121
    s4. |
    s4.\sd |
    s4.*2 |
    s16 s\su s4 |
    s4. |
    s4.\sd |
    s4. |
    
    \barNumberCheck 129
    s4. |
    s16 s\su s4 |
    s4.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 88
    s4.*56
    
    \barNumberCheck 57
    s4.*7 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    
    \barNumberCheck 65
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 88
    s4.*7 |
    
    \barNumberCheck 73
    s4.*56 |
    
    \barNumberCheck 129
    s4.*4 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 76 s8 \tempo 4. = 66 s \tempo 4. = 58 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 4
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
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
