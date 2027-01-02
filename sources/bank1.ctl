; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; This is RAM bank 1, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @bank=1
> $C000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $C000 @expand=#DEF(#TUNE(start,frames)(name) #PUSHS #SIM(start=$C02A,stop=$C04D,sp=$8100)#SIM(start=$start,stop=$C11F)#POKES$FEFF,$58;$8000,$FB;$8001,$76;$8002,$0B;$8003,$78;$8004,$B1;$8005,$20;$8006,$F9#SIM(bc=$frames)#HTML(#AUDIO(sim=$01,start=$8000,stop=$8007,execint=$01,ay=$01)($name.wav))#POPS)

c $C000 Jump Table: Music
@ $C000 label=JumpTable_Music
D $C000 The rest of the game calls the music player through these.
  $C000,$03 Jump to #R$C02A, which the game never uses.
  $C003,$03 Jump to #R$C04E, which the game never uses.
  $C006,$03 Jump to #R$C084.
  $C009,$03 Jump to #R$C06D.
  $C00C,$03 Jump to #R$C092.
  $C00F,$03 Jump to #R$C0A2 to start tune #N($00), for a fight against one of
. the first five opponents.
  $C012,$03 Jump to #R$C0A5 to start tune #N($01), for a fight against one of
. the others.
  $C015,$03 Jump to #R$C0A8 to start tune #N($02), for the high score table. The
. game calls #R$C0A8 directly instead.
  $C018,$03 Jump to #R$C0AB to start tune #N($03), for winning a fight.
  $C01B,$03 Jump to #R$C0AE to start tune #N($04), for losing a fight.
  $C01E,$03 Jump to #R$C0B1 to start tune #N($05), for the end of the game. The
. game calls #R$C0B1 directly instead.
  $C021,$03 Jump to #R$C0B4 to start tune #N($06), for the start of a stage.
  $C024,$03 Jump to #R$C0B7 to start tune #N($07), for the title screen.
  $C027,$03 Jump to #R$C0BA to start tune #N($08), for low energy.

c $C02A Unused Interrupt Setup
@ $C02A label=UnusedInterruptSetup
D $C02A Plays the music on every interrupt, using #R$C057. The game has its own
. way to do this, so it never calls this.
  $C02A,$0D Write #N($FE) to #N$0102 bytes, starting from
. #R$F9A8(#N$FD00).
  $C037,$05 Write a JP instruction to #R$F9A8(#N$FEFE).
  $C03C,$06 Make it jump to #R$C057.
  $C042,$01 Disable interrupts.
  $C043,$03 Call #R$C06D.
  $C046,$04 Point the interrupt register at the table.
  $C04A,$02 Set interrupt mode 2.
  $C04C,$01 Enable interrupts.
  $C04D,$01 Return.

c $C04E Unused Interrupt Restore
@ $C04E label=UnusedInterruptRestore
D $C04E The opposite of #R$C02A, which the game never calls either.
  $C04E,$01 Disable interrupts.
  $C04F,$04 Point the interrupt register back at the ROM.
  $C053,$02 Set interrupt mode 1.
  $C055,$01 Enable interrupts.
  $C056,$01 Return.

c $C057 Unused Interrupt Handler
@ $C057 label=UnusedInterruptHandler
D $C057 Set up by #R$C02A, which the game never calls. It has its own handler at
. #R$A93F@main(InterruptHandler).
  $C057,$01 Call #SKOOLKID$0038(MASK_INT), which reads the keyboard.
  $C058,$08 Stash all of the registers on the stack, apart from the shadow ones.
  $C060,$03 Call #R$C084.
  $C063,$08 Restore the registers from the stack.
  $C06B,$02 Return.

c $C06D Stop Music
@ $C06D label=StopMusic
D $C06D Silences all three channels and stops them from reading any more
. music.
  $C06D,$0B Write #N$01 to *#R$C4A3, *#R$C6A3 and *#R$C8A3, so that no more
. notes are read.
  $C078,$0B Write #N$D1 to *#R$C41B, *#R$C61B and *#R$C81B, to move all of the
. channels to the silent stage of the envelope. #R$C084 has to be called once
. more to act on this.
  $C083,$01 Return.

c $C084 Play Music
@ $C084 label=PlayMusic
D $C084 Called on every interrupt to update all three channels.
  $C084,$05 Stash #REGiy and #REGhl' on the stack.
  $C089,$03 Call #R$C4A4, which carries on to the other two channels.
  $C08C,$05 Restore #REGhl' and #REGiy from the stack.
  $C091,$01 Return.

c $C092 Test Music
@ $C092 label=TestMusic
D $C092 Tests if a tune has finished, which is when all three channels have.
R $C092 O:F Zero flag set if the tune is still playing
  $C092,$06 Return if *#R$C4A3 shows that the first channel is still playing.
  $C098,$02 Move on to *#R$C6A3.
  $C09A,$03 Return if this shows that the second channel is still playing.
  $C09D,$02 Move on to *#R$C8A3.
  $C09F,$02 Set the zero flag if this shows that the third channel is still
. playing.
  $C0A1,$01 Return.

c $C0A2 Start Tune
@ $C0A2 label=StartTune
D $C0A2 Each entry point loads a different tune number into #REGe. The tunes are
. listed at #R$CA35.
E $C0A2 View the equivalent code in;
. #LIST
. { #YAKF$BA2C }
. LIST#
  $C0A2,$02 Set tune #N($00).
N $C0A4 There is a #N($01) byte before each of the other entry points. When the
. code runs on from the one above, this turns the next two bytes into a harmless
. "LD BC" instruction, so the tune number isn't changed again.
B $C0A4,$01 Skip over the next instruction.
@ $C0A5 label=StartTune_SecondFight
  $C0A5,$02 Set tune #N($01).
B $C0A7,$01 Skip over the next instruction.
@ $C0A8 label=StartTune_HighScores
  $C0A8,$02 Set tune #N($02).
B $C0AA,$01 Skip over the next instruction.
@ $C0AB label=StartTune_Win
  $C0AB,$02 Set tune #N($03).
B $C0AD,$01 Skip over the next instruction.
@ $C0AE label=StartTune_Lose
  $C0AE,$02 Set tune #N($04).
B $C0B0,$01 Skip over the next instruction.
@ $C0B1 label=StartTune_GameOver
  $C0B1,$02 Set tune #N($05).
B $C0B3,$01 Skip over the next instruction.
@ $C0B4 label=StartTune_StartStage
  $C0B4,$02 Set tune #N($06).
B $C0B6,$01 Skip over the next instruction.
@ $C0B7 label=StartTune_TitleScreen
  $C0B7,$02 Set tune #N($07).
B $C0B9,$01 Skip over the next instruction.
@ $C0BA label=StartTune_LowEnergy
  $C0BA,$02 Set tune #N($08).
N $C0BC The tune number is in #REGe now.
@ $C0BC label=StartTune_Start
  $C0BC,$01 Disable interrupts.
  $C0BD,$0E Point #REGix at the entry for this tune in #R$CA35.
  $C0CB,$09 Copy the address of the music for the first channel to *#R$C49E.
  $C0D4,$09 Copy the address of the music for the second channel to *#R$C69E.
  $C0DD,$09 Copy the address of the music for the third channel to *#R$C89E.
N $C0E6 Reset all three channels.
  $C0E6,$06 Empty the stack for the first channel, by pointing *#R$C4A0 at
. #R$C49C.
  $C0EC,$06 Empty the stack for the second channel, by pointing *#R$C6A0 at
. #R$C69C.
  $C0F2,$06 Empty the stack for the third channel, by pointing *#R$C8A0 at
. #R$C89C.
  $C0F8,$0A Write #N$00 to *#R$C4A3, *#R$C6A3 and *#R$C8A3, as none of the
. channels have finished.
  $C102,$09 Write #N$00 to *#R$C49C, *#R$C69C and *#R$C89C, as no calls or loops
. are being used yet.
  $C10B,$09 Write #N$00 to *#R$C4A2, *#R$C6A2 and *#R$C8A2, so that no new notes
. are held back.
  $C114,$0A Write #N$01 to *#R$C49D, *#R$C69D and *#R$C89D, so that every
. channel reads some music straight away.
  $C11E,$01 Enable interrupts.
  $C11F,$01 Return.

c $C120 Read Music
@ $C120 label=ReadMusic
D $C120 Reads the music for one channel until there is something to play. Each
. channel has its own stack for this, which holds the address of the music along
. with any calls and loops.
R $C120 D Page which holds the variables for this channel
R $C120 O:F Carry flag set if there is a new note
N $C120 The music is made of these.
. #TABLE(default,centre,left)
. { =h Value | =h Meaning }
. { #N($00)-#N($67) | A note, from #R$C97F, and its length }
. { #N($68) | Let the last note carry on, and its length }
. { #N($69)-#N($7F) | Silence, and its length }
. { #N($80) | End of the music }
. { #N($82) | Return }
. { #N($84) | Call an address }
. { #N($86) | Jump to an address }
. { #N($88) | Address of the pitch changes }
. { #N($8A) | Address of the envelope }
. { #N($8C) | Address of both of these }
. { #N($8E) | Address of the note lengths }
. { #N($90) | Write a byte to the variables }
. { #N($92) | Start a loop, and how many times to play it }
. { #N($94) | End of a loop }
. TABLE#
  $C120,$02 Fetch the return address into #REGix, as the stack is used for other
. things here.
  $C122,$01 Fetch the number of steps left into #REGb, and how deep the calls
. and loops are into #REGc.
  $C123,$02 Jump to #R$C134 if there are any steps left.
  $C125,$01 Fetch the address of the music.
N $C126 Read the next byte.
@ $C126 label=ReadMusic_Next
  $C126,$02 Fetch the byte, and move on.
  $C128,$04 Jump to #R$C1F8 if this is a note.
  $C12C,$02 Jump to #R$C138 unless this is command #N($80).
N $C12E Command #N($80): the end of the music for this channel.
  $C12E,$05 Set the flag which shows that the channel has finished.
  $C133,$01 Stash the address of the music on the stack.
N $C134 There is nothing new to play in this step.
@ $C134 label=ReadMusic_Finish
  $C134,$01 Clear the carry flag, to show this.
  $C135,$01 Stash the number of steps and the depth on the stack.
  $C136,$02 Return, by jumping to the address in #REGix.
N $C138 Find out which command this is.
@ $C138 label=ReadMusic_Command
  $C138,$04 Count the commands from #N$00.
  $C13C,$03 Jump to #R$C146 unless this is command #N($82).
N $C13F Command #N($82): return from a call.
  $C13F,$01 Restore the address of the music from the stack.
  $C140,$04 Take away one level, and jump back to #R$C126.
  $C144,$02 This stops the game if there was nothing to return from.
N $C146 Try the next command.
@ $C146 label=ReadMusic_Command_Call
  $C146,$03 Jump to #R$C159 unless this is command #N($84).
N $C149 Command #N($84): call another piece of music.
  $C149,$01 Add one level.
  $C14A,$05 Stop the game here if there are too many levels.
  $C14F,$05 Fetch the address of the piece, keeping the page for this channel in
. #REGa.
  $C154,$01 Stash the current address on the stack.
  $C155,$02 Switch to the new address.
  $C157,$02 Jump back to #R$C126.
N $C159 Try the next command.
@ $C159 label=ReadMusic_Command_Jump
  $C159,$03 Jump to #R$C164 unless this is command #N($86).
N $C15C Command #N($86): jump to another address.
  $C15C,$04 Fetch the address, keeping the page for this channel in #REGa.
  $C160,$02 Switch to the new address.
  $C162,$02 Jump back to #R$C126.
N $C164 Try the next command.
@ $C164 label=ReadMusic_Command_PitchChanges
  $C164,$03 Jump to #R$C17C unless this is command #N($88).
N $C167 Command #N($88): set how the pitch changes during each note.
  $C167,$05 Fetch the address, keeping the page for this channel in #REGa.
  $C16C,$01 Stash the address of the music on the stack.
  $C16D,$04 Point #REGde at the variables for this channel.
  $C171,$02 Set a counter for #N$0F bytes.
N $C173 Copy the next byte.
@ $C173 label=ReadMusic_Command_PitchChanges_Loop
  $C173,$06 Copy one byte, and loop back to #R$C173 until all of them have been
. copied.
  $C179,$01 Restore the address of the music from the stack.
  $C17A,$02 Jump back to #R$C126.
N $C17C Try the next command.
@ $C17C label=ReadMusic_Command_Envelope
  $C17C,$03 Jump to #R$C194 unless this is command #N($8A).
N $C17F Command #N($8A): set the envelope, which is how the volume changes
. during each note.
  $C17F,$05 Fetch the address, keeping the page for this channel in #REGa.
  $C184,$01 Stash the address of the music on the stack.
  $C185,$04 Point #REGde at the variables for this channel.
  $C189,$02 Set a counter for #N$09 bytes.
N $C18B Copy the next byte.
@ $C18B label=ReadMusic_Command_Envelope_Loop
  $C18B,$06 Copy one byte, and loop back to #R$C18B until all of them have been
. copied.
  $C191,$01 Restore the address of the music from the stack.
  $C192,$02 Jump back to #R$C126.
N $C194 Try the next command.
@ $C194 label=ReadMusic_Command_AllSettings
  $C194,$03 Jump to #R$C1AD unless this is command #N($8C).
N $C197 Command #N($8C): set both of these at once. None of the tunes use this.
  $C197,$05 Fetch the address, keeping the page for this channel in #REGa.
  $C19C,$01 Stash the address of the music on the stack.
  $C19D,$04 Point #REGde at the variables for this channel.
  $C1A1,$02 Set a counter for #N$1C bytes.
N $C1A3 Copy the next byte.
@ $C1A3 label=ReadMusic_Command_AllSettings_Loop
  $C1A3,$06 Copy one byte, and loop back to #R$C1A3 until all of them have been
. copied.
  $C1A9,$01 Restore the address of the music from the stack.
  $C1AA,$03 Jump back to #R$C126.
N $C1AD Try the next command.
@ $C1AD label=ReadMusic_Command_NoteLengths
  $C1AD,$03 Jump to #R$C1C6 unless this is command #N($8E).
N $C1B0 Command #N($8E): set the lengths of the notes.
  $C1B0,$05 Fetch the address, keeping the page for this channel in #REGa.
  $C1B5,$01 Stash the address of the music on the stack.
  $C1B6,$04 Point #REGde at the variables for this channel.
  $C1BA,$02 Set a counter for #N$20 bytes.
N $C1BC Copy the next byte.
@ $C1BC label=ReadMusic_Command_NoteLengths_Loop
  $C1BC,$06 Copy one byte, and loop back to #R$C1BC until all of them have been
. copied.
  $C1C2,$01 Restore the address of the music from the stack.
  $C1C3,$03 Jump back to #R$C126.
N $C1C6 Try the next command.
@ $C1C6 label=ReadMusic_Command_Write
  $C1C6,$03 Jump to #R$C1CF unless this is command #N($90).
N $C1C9 Command #N($90): write a byte to the variables for this channel. None of
. the tunes use this, and nothing sets #REGe to say where the byte should go.
  $C1C9,$03 Copy the byte, and move on.
  $C1CC,$03 Jump back to #R$C126.
N $C1CF Try the next command.
@ $C1CF label=ReadMusic_Command_Loop
  $C1CF,$03 Jump to #R$C1E1 unless this is command #N($92).
N $C1D2 Command #N($92): start a loop.
  $C1D2,$02 Fetch the number of times to play it.
  $C1D4,$02 Stash the address where the loop starts and the counter on the
. stack.
  $C1D6,$04 Add #N$04 levels.
  $C1DA,$05 Jump back to #R$C126 unless there are too many levels.
  $C1DF,$02 Stop the game here.
N $C1E1 Only one command is left. Any others stop the game here.
@ $C1E1 label=ReadMusic_Command_LoopEnd
  $C1E1,$03 Stop the game unless this is command #N($94).
N $C1E4 Command #N($94): the end of a loop.
  $C1E4,$04 Take one off the counter, and jump to #R$C1EE if the loop is over.
  $C1E8,$03 Go back to the address where the loop starts, and stash it and the
. counter on the stack again.
  $C1EB,$03 Jump back to #R$C126.
N $C1EE The loop is over.
@ $C1EE label=ReadMusic_Command_LoopOver
  $C1EE,$01 Drop the address where the loop starts from the stack.
  $C1EF,$04 Take away #N$04 levels.
  $C1F3,$03 Jump back to #R$C126.
  $C1F6,$02 This stops the game if there was no loop to finish.
N $C1F8 This isn't a command. #REGa is double the value from the music.
@ $C1F8 label=ReadMusic_Note
  $C1F8,$04 Jump to #R$C212 if this is a note, which is anything below #N($68).
  $C1FC,$02 Jump to #R$C20A if this is #N$69 or more.
N $C1FE The value #N$68 lets the last note carry on.
@ $C1FE label=ReadMusic_Hold
  $C1FE,$07 Look up the length in the list for this channel.
  $C205,$02 Stash the address of the music, the number of steps and the depth on
. the stack.
  $C207,$01 Clear the carry flag, to show that there isn't a new note.
  $C208,$02 Return, by jumping to the address in #REGix.
N $C20A Anything from #N$69 to #N$7F is meant to silence the channel. This is a
. mistake, as it fetches a byte from the ROM instead of using the number
. #N($D1), which is the low byte of the silent stage. None of the tunes use
. this.
@ $C20A label=ReadMusic_Silence
  $C20A,$06 Write the byte to the envelope stage for this channel.
  $C210,$02 Jump to #R$C1FE.
N $C212 Play a note.
@ $C212 label=ReadMusic_PlayNote
  $C212,$01 Stash the note on the stack.
  $C213,$07 Look up the length in the list for this channel, and move on.
  $C21A,$01 Restore the note from the stack.
  $C21B,$02 Stash the address of the music, the number of steps and the depth on
. the stack.
  $C21D,$06 Point #REGhl at the entry for this note in #R$C97F.
  $C223,$04 Fetch the pitch.
  $C227,$06 Write this to the settings for the next note.
  $C22D,$01 Set the carry flag, to show that there is a new note.
  $C22E,$01 Point #REGde back at the variables for this channel.
  $C22F,$02 Return, by jumping to the address in #REGix.

c $C231 Add To Address
@ $C231 label=AddToAddress
D $C231 Adds a single byte to an address.
R $C231 A Offset to add
R $C231 HL Address
R $C231 O:HL Address with the offset added
  $C231,$02 Add the offset to the low byte.
  $C233,$01 Return if the high byte stays the same.
  $C234,$01 Add one to the high byte.
  $C235,$01 Return.

s $C236
  $C236,$01CA

b $C400 Channel One Data
@ $C400 label=ChannelOneData
D $C400 Used while playing the first channel of the music.
N $C400 The settings for the note which is playing. The pitch can change in four
. stages, which count down from the last one.
  $C400,$04 Number of steps in each stage.
W $C404,$08 Change in pitch for each step of each stage.
@ $C40C label=ChannelOne_PitchDelay
  $C40C,$01 Delay before the pitch starts to change.
@ $C40D label=ChannelOne_PitchSpeed
  $C40D,$01 Speed of the changes.
@ $C40E label=ChannelOne_PitchRepeat
  $C40E,$01 What to do after the last stage: stop at #N($00), repeat if
. positive, or repeat from the first pitch if negative.
@ $C40F label=ChannelOne_NotePitch
W $C40F,$02 Pitch of the note.
@ $C411 label=ChannelOne_DecayRate
  $C411,$01 Rate for fading to the level below.
@ $C412 label=ChannelOne_ReleaseRate
  $C412,$01 Rate for fading out.
@ $C413 label=ChannelOne_ReleaseTime
  $C413,$01 Fetched for fading out, but not used.
@ $C414 label=ChannelOne_HoldLevel
  $C414,$01 Level for holding the note.
@ $C415 label=ChannelOne_Level
  $C415,$01 Level now, which is #N$08 times the volume.
  $C416,$01 Highest level.
@ $C417 label=ChannelOne_Rate
  $C417,$01 Rate of change, which starts with the attack.
  $C418,$01 Steps left before fading out.
@ $C419 label=ChannelOne_EnvelopeSpeed
  $C419,$01 Speed of the envelope.
N $C41A How far the note has got.
@ $C41A label=ChannelOne_EnvelopeCounter
  $C41A,$01 Frames until the next step of the envelope.
@ $C41B label=ChannelOne_EnvelopeStage
  $C41B,$01 Low byte of the code for this stage of the envelope.
@ $C41C label=ChannelOne_PitchStage
  $C41C,$01 Stage of the pitch changes.
  $C41D,$01 Steps left in this stage.
W $C41E,$02 Change in pitch for each step.
@ $C420 label=ChannelOne_Pitch
W $C420,$02 Pitch now.
@ $C422 label=ChannelOne_PitchCounter
  $C422,$01 Frames until the next change in pitch.
N $C423 The settings for the next note, which are copied to the start of this
. data.
@ $C423 label=ChannelOne_NextNote
  $C423,$0F Pitch changes.
W $C432,$02 Pitch.
  $C434,$09 Envelope.
  $C43D,$1F Unused.
@ $C45C label=ChannelOne_NoteLengths
  $C45C,$20 Lengths of the notes, in frames.
  $C47C,$20 Stack for calls and loops.
N $C49C These are at the top of the stack.
@ $C49C label=ChannelOne_Depth
  $C49C,$01 How deep the calls and loops are.
@ $C49D label=ChannelOne_FramesLeft
  $C49D,$01 Frames left before reading more music.
@ $C49E label=ChannelOne_MusicAddress
W $C49E,$02 Address of the music.
@ $C4A0 label=ChannelOne_StackPointer
W $C4A0,$02 Stack pointer.
@ $C4A2 label=ChannelOne_NoteDelay
  $C4A2,$01 Holds back new notes, but it is always #N$00.
@ $C4A3 label=ChannelOne_FinishedFlag
  $C4A3,$01 Set when the music for this channel has finished.

c $C4A4 Play Channel One
@ $C4A4 label=PlayChannelOne
D $C4A4 Plays one step of the first channel. All three channels have the same
. code. Each one is in the same page of memory as its variables, and the stages
. of the envelope have the same low bytes.
  $C4A4,$04 Keep the stack pointer in *#R$C587, as the stack is used to fetch
. and store the variables.
N $C4A8 Test if it is time for the next step of the envelope.
  $C4A8,$07 Take one off *#R$C41A, and jump to #R$C4F8 if it isn't zero yet.
  $C4AF,$04 Reset the counter from *#R$C419.
  $C4B3,$05 Fetch the level and the highest level from *#R$C415, then the rate
. and the time left from *#R$C417.
  $C4B8,$04 Jump to the code for the stage in *#R$C41B, which is a low byte in
. this page.
N $C4BC Fade to the level for holding the note.
@ $C4BC label=PlayChannelOne_Decay
  $C4BC,$04 Fetch the level for holding from *#R$C414.
  $C4C0,$03 Take the rate away from the level.
  $C4C3,$03 Jump to #R$C4E3 unless it has gone past the level for holding.
  $C4C6,$03 Use the level for holding.
  $C4C9,$03 Move on to the next stage, which is at #R$C4E3.
N $C4CC Fade out at the end of the note.
@ $C4CC label=PlayChannelOne_Release
  $C4CC,$03 Take the rate away from the level.
  $C4CF,$02 Jump to #R$C4F2 unless it has gone past zero.
N $C4D1 The note is over. #R$C06D uses this stage to silence the channel.
@ $C4D1 label=PlayChannelOne_Silent
  $C4D1,$02 Set the level to #N$00.
  $C4D3,$04 Use the stage at #R$C4F2 from now on, and jump to #R$C4EF.
N $C4D7 Get louder at the start of the note.
@ $C4D7 label=PlayChannelOne_Attack
  $C4D7,$03 Add the rate to the level.
  $C4DA,$03 Jump to #R$C4E3 if it hasn't reached the highest level.
  $C4DD,$03 Fetch the rate for the next stage from *#R$C411.
  $C4E0,$02 Move on to the next stage, which is at #R$C4BC.
  $C4E2,$01 Use the highest level.
N $C4E3 All of the stages meet here, and this is all that happens while the note
. is held.
@ $C4E3 label=PlayChannelOne_Hold
  $C4E3,$02 Take one off the time left, and jump to #R$C4EE unless it is time to
. fade out.
  $C4E5,$03 Fetch the rate for fading out from *#R$C412.
  $C4E8,$02 Fetch *#R$C413, although nothing uses this.
  $C4EA,$02 Start from the level for holding.
  $C4EC,$02 Move on to the last stage, which is at #R$C4CC.
N $C4EE Store the stage.
@ $C4EE label=PlayChannelOne_SetStage
  $C4EE,$01 Fetch the low byte of the stage.
N $C4EF The silent stage joins in here.
@ $C4EF label=PlayChannelOne_StoreStage
  $C4EF,$03 Write this to *#R$C41B.
N $C4F2 Store the envelope. Once the note is over, this is the only thing which
. happens.
@ $C4F2 label=PlayChannelOne_StoreEnvelope
  $C4F2,$02 Write the rate, the time left and the level back, using the stack.
  $C4F4,$04 Restore the stack pointer from *#R$C587.
N $C4F8 Set the volume of the channel.
@ $C4F8 label=PlayChannelOne_SetVolume
  $C4F8,$02 Choose sound register #N($08), which is the volume of channel A.
  $C4FA,$03 Fetch the level from *#R$C415.
  $C4FD,$06 Divide this by #N($08), as the sound chip only has #N$10 levels.
  $C503,$03 Call #R$C7E3.
N $C506 Change the pitch, for effects like vibrato.
  $C506,$06 Jump to #R$C50F if *#R$C40C shows that the pitch can change already.
  $C50C,$03 Take one off the delay, and jump to #R$C54C if there is any left.
N $C50F Test if it is time for the next step.
@ $C50F label=PlayChannelOne_ChangePitch
  $C50F,$05 Take one off *#R$C422, and jump to #R$C54C if it isn't zero yet.
  $C514,$04 Reset the counter from *#R$C40D.
  $C518,$06 Fetch the stage, the steps left, the change and the pitch from
. *#R$C41C.
  $C51E,$04 Jump to #R$C549 if there are no steps left.
  $C522,$01 Add the change to the pitch.
  $C523,$02 Take one off the steps left, and jump to #R$C549 if there are more.
  $C525,$04 Move on to the next stage, and jump to #R$C537 if there is one. The
. stages count down.
N $C529 That was the last stage.
  $C529,$02 Go back to stage #N$03.
  $C52B,$06 Jump to #R$C549 if *#R$C40E is zero, so the pitch stays the same
. from now on.
  $C531,$03 Jump to #R$C537 if it is positive, so the changes repeat from this
. pitch.
  $C534,$03 Otherwise go back to the pitch of the note, from *#R$C40F.
N $C537 Fetch the settings for this stage.
@ $C537 label=PlayChannelOne_NextPitchStage
  $C537,$04 Fetch the number of steps from *#R$C400, and stash it on the stack.
  $C53B,$06 Point #REGbc at the change for this stage in *#R$C404.
  $C541,$04 Fetch the change.
  $C545,$02 Move this to #REGde, and put the stage back in #REGc.
  $C547,$02 Restore the number of steps from the stack.
N $C549 Store all of these.
@ $C549 label=PlayChannelOne_StorePitch
  $C549,$03 Write them back to *#R$C41C, using the stack.
N $C54C Set the pitch of the channel.
@ $C54C label=PlayChannelOne_SetPitch
  $C54C,$02 Choose sound register #N($00), which is the pitch of channel A.
  $C54E,$04 Restore the stack pointer from *#R$C587.
  $C552,$06 Fetch the pitch from *#R$C420, and call #R$C7DB.
N $C558 Read some more of the music.
  $C558,$07 Jump to #R$C6A8 if *#R$C4A3 shows that this channel has finished.
  $C55F,$02 Point #REGd at the page which holds the variables for this channel.
  $C561,$04 Switch to the stack for this channel, from *#R$C4A0.
  $C565,$03 Call #R$C120.
  $C568,$04 Write the stack pointer back to *#R$C4A0.
  $C56C,$04 Restore the stack pointer from *#R$C587.
  $C570,$03 Point #REGhl at *#R$C4A2.
  $C573,$04 Take one off this, and jump to #R$C6A8 if new notes are being held
. back. Nothing ever does this.
  $C577,$04 Put it back to #N($00), and jump to #R$C6A8 if there isn't a new
. note.
N $C57B Start the new note.
  $C57B,$01 Set the channel to #N$00.
  $C57C,$02 Use a mask of #N($38), which turns the noise off.
  $C57E,$03 Point #REGhl at the settings for the note, at *#R$C423.
  $C581,$03 Call #R$C787.
  $C584,$03 Jump to #R$C6A8.

g $C587 Music Stack Pointer
@ $C587 label=Music_StackPointer
D $C587 The stack pointer is kept here while #R$C4A4 uses the stack for other
. things.
W $C587,$02

s $C589
  $C589,$77

b $C600 Channel Two Data
@ $C600 label=ChannelTwoData
D $C600 Used while playing the second channel of the music.
N $C600 The settings for the note which is playing. The pitch can change in four
. stages, which count down from the last one.
  $C600,$04 Number of steps in each stage.
W $C604,$08 Change in pitch for each step of each stage.
@ $C60C label=ChannelTwo_PitchDelay
  $C60C,$01 Delay before the pitch starts to change.
@ $C60D label=ChannelTwo_PitchSpeed
  $C60D,$01 Speed of the changes.
@ $C60E label=ChannelTwo_PitchRepeat
  $C60E,$01 What to do after the last stage: stop at #N($00), repeat if
. positive, or repeat from the first pitch if negative.
@ $C60F label=ChannelTwo_NotePitch
W $C60F,$02 Pitch of the note.
@ $C611 label=ChannelTwo_DecayRate
  $C611,$01 Rate for fading to the level below.
@ $C612 label=ChannelTwo_ReleaseRate
  $C612,$01 Rate for fading out.
@ $C613 label=ChannelTwo_ReleaseTime
  $C613,$01 Fetched for fading out, but not used.
@ $C614 label=ChannelTwo_HoldLevel
  $C614,$01 Level for holding the note.
@ $C615 label=ChannelTwo_Level
  $C615,$01 Level now, which is #N$08 times the volume.
  $C616,$01 Highest level.
@ $C617 label=ChannelTwo_Rate
  $C617,$01 Rate of change, which starts with the attack.
  $C618,$01 Steps left before fading out.
@ $C619 label=ChannelTwo_EnvelopeSpeed
  $C619,$01 Speed of the envelope.
N $C61A How far the note has got.
@ $C61A label=ChannelTwo_EnvelopeCounter
  $C61A,$01 Frames until the next step of the envelope.
@ $C61B label=ChannelTwo_EnvelopeStage
  $C61B,$01 Low byte of the code for this stage of the envelope.
@ $C61C label=ChannelTwo_PitchStage
  $C61C,$01 Stage of the pitch changes.
  $C61D,$01 Steps left in this stage.
W $C61E,$02 Change in pitch for each step.
@ $C620 label=ChannelTwo_Pitch
W $C620,$02 Pitch now.
@ $C622 label=ChannelTwo_PitchCounter
  $C622,$01 Frames until the next change in pitch.
N $C623 The settings for the next note, which are copied to the start of this
. data.
@ $C623 label=ChannelTwo_NextNote
  $C623,$0F Pitch changes.
W $C632,$02 Pitch.
  $C634,$09 Envelope.
  $C63D,$1F Unused.
@ $C65C label=ChannelTwo_NoteLengths
  $C65C,$20 Lengths of the notes, in frames.
  $C67C,$20 Stack for calls and loops.
N $C69C These are at the top of the stack.
@ $C69C label=ChannelTwo_Depth
  $C69C,$01 How deep the calls and loops are.
@ $C69D label=ChannelTwo_FramesLeft
  $C69D,$01 Frames left before reading more music.
@ $C69E label=ChannelTwo_MusicAddress
W $C69E,$02 Address of the music.
@ $C6A0 label=ChannelTwo_StackPointer
W $C6A0,$02 Stack pointer.
@ $C6A2 label=ChannelTwo_NoteDelay
  $C6A2,$01 Holds back new notes, but it is always #N$00.
@ $C6A3 label=ChannelTwo_FinishedFlag
  $C6A3,$01 Set when the music for this channel has finished.
  $C6A4,$04 Unused.

c $C6A8 Play Channel Two
@ $C6A8 label=PlayChannelTwo
D $C6A8 Plays one step of the second channel. This is the same as #R$C4A4, apart
. from the variables.
  $C6A8,$07 Take one off *#R$C61A, and jump to #R$C6F8 if it isn't zero yet.
  $C6AF,$04 Reset the counter from *#R$C619.
  $C6B3,$05 Fetch the level and the highest level from *#R$C615, then the rate
. and the time left from *#R$C617.
  $C6B8,$04 Jump to the code for the stage in *#R$C61B, which is a low byte in
. this page.
N $C6BC Fade to the level for holding the note.
@ $C6BC label=PlayChannelTwo_Decay
  $C6BC,$04 Fetch the level for holding from *#R$C614.
  $C6C0,$03 Take the rate away from the level.
  $C6C3,$03 Jump to #R$C6E3 unless it has gone past the level for holding.
  $C6C6,$03 Use the level for holding.
  $C6C9,$03 Move on to the next stage, which is at #R$C6E3.
N $C6CC Fade out at the end of the note.
@ $C6CC label=PlayChannelTwo_Release
  $C6CC,$03 Take the rate away from the level.
  $C6CF,$02 Jump to #R$C6F2 unless it has gone past zero.
N $C6D1 The note is over. #R$C06D uses this stage to silence the channel.
@ $C6D1 label=PlayChannelTwo_Silent
  $C6D1,$02 Set the level to #N$00.
  $C6D3,$04 Use the stage at #R$C6F2 from now on, and jump to #R$C6EF.
N $C6D7 Get louder at the start of the note.
@ $C6D7 label=PlayChannelTwo_Attack
  $C6D7,$03 Add the rate to the level.
  $C6DA,$03 Jump to #R$C6E3 if it hasn't reached the highest level.
  $C6DD,$03 Fetch the rate for the next stage from *#R$C611.
  $C6E0,$02 Move on to the next stage, which is at #R$C6BC.
  $C6E2,$01 Use the highest level.
N $C6E3 All of the stages meet here, and this is all that happens while the note
. is held.
@ $C6E3 label=PlayChannelTwo_Hold
  $C6E3,$02 Take one off the time left, and jump to #R$C6EE unless it is time to
. fade out.
  $C6E5,$03 Fetch the rate for fading out from *#R$C612.
  $C6E8,$02 Fetch *#R$C613, although nothing uses this.
  $C6EA,$02 Start from the level for holding.
  $C6EC,$02 Move on to the last stage, which is at #R$C6CC.
N $C6EE Store the stage.
@ $C6EE label=PlayChannelTwo_SetStage
  $C6EE,$01 Fetch the low byte of the stage.
N $C6EF The silent stage joins in here.
@ $C6EF label=PlayChannelTwo_StoreStage
  $C6EF,$03 Write this to *#R$C61B.
N $C6F2 Store the envelope. Once the note is over, this is the only thing which
. happens.
@ $C6F2 label=PlayChannelTwo_StoreEnvelope
  $C6F2,$02 Write the rate, the time left and the level back, using the stack.
  $C6F4,$04 Restore the stack pointer from *#R$C587.
N $C6F8 Set the volume of the channel.
@ $C6F8 label=PlayChannelTwo_SetVolume
  $C6F8,$02 Choose sound register #N($09), which is the volume of channel B.
  $C6FA,$03 Fetch the level from *#R$C615.
  $C6FD,$06 Divide this by #N($08), as the sound chip only has #N$10 levels.
  $C703,$03 Call #R$C7E3.
N $C706 Change the pitch, for effects like vibrato.
  $C706,$06 Jump to #R$C70F if *#R$C60C shows that the pitch can change already.
  $C70C,$03 Take one off the delay, and jump to #R$C74C if there is any left.
N $C70F Test if it is time for the next step.
@ $C70F label=PlayChannelTwo_ChangePitch
  $C70F,$05 Take one off *#R$C622, and jump to #R$C74C if it isn't zero yet.
  $C714,$04 Reset the counter from *#R$C60D.
  $C718,$06 Fetch the stage, the steps left, the change and the pitch from
. *#R$C61C.
  $C71E,$04 Jump to #R$C749 if there are no steps left.
  $C722,$01 Add the change to the pitch.
  $C723,$02 Take one off the steps left, and jump to #R$C749 if there are more.
  $C725,$04 Move on to the next stage, and jump to #R$C737 if there is one. The
. stages count down.
N $C729 That was the last stage.
  $C729,$02 Go back to stage #N$03.
  $C72B,$06 Jump to #R$C749 if *#R$C60E is zero, so the pitch stays the same
. from now on.
  $C731,$03 Jump to #R$C737 if it is positive, so the changes repeat from this
. pitch.
  $C734,$03 Otherwise go back to the pitch of the note, from *#R$C60F.
N $C737 Fetch the settings for this stage.
@ $C737 label=PlayChannelTwo_NextPitchStage
  $C737,$04 Fetch the number of steps from *#R$C600, and stash it on the stack.
  $C73B,$06 Point #REGbc at the change for this stage in *#R$C604.
  $C741,$04 Fetch the change.
  $C745,$02 Move this to #REGde, and put the stage back in #REGc.
  $C747,$02 Restore the number of steps from the stack.
N $C749 Store all of these.
@ $C749 label=PlayChannelTwo_StorePitch
  $C749,$03 Write them back to *#R$C61C, using the stack.
N $C74C Set the pitch of the channel.
@ $C74C label=PlayChannelTwo_SetPitch
  $C74C,$02 Choose sound register #N($02), which is the pitch of channel B.
  $C74E,$04 Restore the stack pointer from *#R$C587.
  $C752,$06 Fetch the pitch from *#R$C620, and call #R$C7DB.
N $C758 Read some more of the music.
  $C758,$08 Jump to #R$C8A8 if *#R$C6A3 shows that this channel has finished.
  $C760,$04 Switch to the stack for this channel, from *#R$C6A0.
  $C764,$03 Call #R$C120.
  $C767,$04 Write the stack pointer back to *#R$C6A0.
  $C76B,$04 Restore the stack pointer from *#R$C587.
  $C76F,$03 Point #REGhl at *#R$C6A2.
  $C772,$04 Take one off this, and jump to #R$C8A8 if new notes are being held
. back. Nothing ever does this.
  $C776,$04 Put it back to #N($00), and jump to #R$C8A8 if there isn't a new
. note.
N $C77A Start the new note.
  $C77A,$02 Set the channel to #N$01.
  $C77C,$02 Use a mask of #N($38), which turns the noise off.
  $C77E,$03 Point #REGhl at the settings for the note, at *#R$C623.
  $C781,$03 Call #R$C787.
  $C784,$03 Jump to #R$C8A8.

c $C787 Start Note
@ $C787 label=StartNote
D $C787 Copies the settings for a note into the variables for a channel, then
. turns the tone and the noise for that channel on or off.
R $C787 A Channel, from #N$00 to #N$02
R $C787 E Mask for the noise bits, where a reset bit turns the noise on
R $C787 HL Address of the settings for the note
  $C787,$01 Copy the channel to #REGd.
  $C788,$01 Stash the channel and the mask on the stack.
  $C789,$04 Turn the channel into the page for its variables.
  $C78D,$02 Point #REGde at the start of the page.
  $C78F,$03 Set a counter for #N$1A bytes.
  $C792,$03 Copy #REGde to #REGix (using the stack).
  $C795,$02 Copy the settings for the note.
  $C797,$03 Copy the last byte again, to start the counter for the speed of the
. envelope.
  $C79A,$01 Point #REGhl at the stage of the envelope.
  $C79B,$02 Start with the attack.
  $C79D,$03 Start with stage #N$04 of the pitch changes. It uses the settings
. for stage #N($03), so that stage happens twice the first time.
  $C7A0,$05 Copy the number of steps.
  $C7A5,$0A Copy the change in pitch.
  $C7AF,$0A Copy the pitch of the note.
  $C7B9,$06 Start the counter for the speed of the pitch changes.
N $C7BF Turn on the tone for this channel.
  $C7BF,$01 Restore the channel and the mask from the stack.
  $C7C0,$01 Count the channels from #N$01.
  $C7C1,$03 Start with bits 0 and 3, using the carry flag for bit 0.
N $C7C4 Move to the bits for this channel.
@ $C7C4 label=StartNote_Loop
  $C7C4,$03 Move the bits left by one place, and loop back to #R$C7C4 until they
. are the ones for this channel.
  $C7C7,$03 Point #REGhl at *#R$C7DA.
  $C7CA,$03 Clear both of the bits for this channel, and leave the others alone.
  $C7CD,$02,b$01 Keep only bits 0-5.
  $C7CF,$01 Keep the result in #REGb.
  $C7D0,$02 Use the mask to find the bit which turns the noise off.
  $C7D2,$01 Combine this with the other channels.
  $C7D3,$01 Write the result to *#R$C7DA.
  $C7D4,$01 Copy it to #REGe.
  $C7D5,$02 Choose sound register #N($07), which is the mixer.
  $C7D7,$03 Jump to #R$C7E3.

g $C7DA Mixer Settings
@ $C7DA label=Mixer_Settings
D $C7DA Which channels are using tone and noise. #R$C787 updates this.
  $C7DA,$01

c $C7DB Set Pitch
@ $C7DB label=SetPitch
D $C7DB Sends the pitch of a note to the sound chip, which keeps it in a pair
. of registers.
R $C7DB C Sound register number for the low byte
R $C7DB HL Pitch
  $C7DB,$01 Fetch the low byte of the pitch.
  $C7DC,$01 Stash the sound register number on the stack.
  $C7DD,$03 Call #R$C7E3.
  $C7E0,$01 Restore the sound register number from the stack.
  $C7E1,$01 Fetch the high byte of the pitch.
  $C7E2,$01 Move on to the next sound register.
N $C7E3 Other routines use this part, to write to any sound register.
@ $C7E3 label=SetSoundRegister
  $C7E3,$01 Fetch the sound register number.
  $C7E4,$05 Choose the sound register.
  $C7E9,$05 Write the value to it.
  $C7EE,$01 Return.

s $C7EF
  $C7EF,$11

b $C800 Channel Three Data
@ $C800 label=ChannelThreeData
D $C800 Used while playing the third channel of the music.
N $C800 The settings for the note which is playing. The pitch can change in four
. stages, which count down from the last one.
  $C800,$04 Number of steps in each stage.
W $C804,$08 Change in pitch for each step of each stage.
@ $C80C label=ChannelThree_PitchDelay
  $C80C,$01 Delay before the pitch starts to change.
@ $C80D label=ChannelThree_PitchSpeed
  $C80D,$01 Speed of the changes.
@ $C80E label=ChannelThree_PitchRepeat
  $C80E,$01 What to do after the last stage: stop at #N($00), repeat if
. positive, or repeat from the first pitch if negative.
@ $C80F label=ChannelThree_NotePitch
W $C80F,$02 Pitch of the note.
@ $C811 label=ChannelThree_DecayRate
  $C811,$01 Rate for fading to the level below.
@ $C812 label=ChannelThree_ReleaseRate
  $C812,$01 Rate for fading out.
@ $C813 label=ChannelThree_ReleaseTime
  $C813,$01 Fetched for fading out, but not used.
@ $C814 label=ChannelThree_HoldLevel
  $C814,$01 Level for holding the note.
@ $C815 label=ChannelThree_Level
  $C815,$01 Level now, which is #N$08 times the volume.
  $C816,$01 Highest level.
@ $C817 label=ChannelThree_Rate
  $C817,$01 Rate of change, which starts with the attack.
  $C818,$01 Steps left before fading out.
@ $C819 label=ChannelThree_EnvelopeSpeed
  $C819,$01 Speed of the envelope.
N $C81A How far the note has got.
@ $C81A label=ChannelThree_EnvelopeCounter
  $C81A,$01 Frames until the next step of the envelope.
@ $C81B label=ChannelThree_EnvelopeStage
  $C81B,$01 Low byte of the code for this stage of the envelope.
@ $C81C label=ChannelThree_PitchStage
  $C81C,$01 Stage of the pitch changes.
  $C81D,$01 Steps left in this stage.
W $C81E,$02 Change in pitch for each step.
@ $C820 label=ChannelThree_Pitch
W $C820,$02 Pitch now.
@ $C822 label=ChannelThree_PitchCounter
  $C822,$01 Frames until the next change in pitch.
N $C823 The settings for the next note, which are copied to the start of this
. data.
@ $C823 label=ChannelThree_NextNote
  $C823,$0F Pitch changes.
W $C832,$02 Pitch.
  $C834,$09 Envelope.
  $C83D,$1F Unused.
@ $C85C label=ChannelThree_NoteLengths
  $C85C,$20 Lengths of the notes, in frames.
  $C87C,$20 Stack for calls and loops.
N $C89C These are at the top of the stack.
@ $C89C label=ChannelThree_Depth
  $C89C,$01 How deep the calls and loops are.
@ $C89D label=ChannelThree_FramesLeft
  $C89D,$01 Frames left before reading more music.
@ $C89E label=ChannelThree_MusicAddress
W $C89E,$02 Address of the music.
@ $C8A0 label=ChannelThree_StackPointer
W $C8A0,$02 Stack pointer.
@ $C8A2 label=ChannelThree_NoteDelay
  $C8A2,$01 Holds back new notes, but it is always #N$00.
@ $C8A3 label=ChannelThree_FinishedFlag
  $C8A3,$01 Set when the music for this channel has finished.
  $C8A4,$04 Unused.

c $C8A8 Play Channel Three
@ $C8A8 label=PlayChannelThree
D $C8A8 Plays one step of the third channel. This is the same as #R$C4A4, apart
. from the variables.
  $C8A8,$07 Take one off *#R$C81A, and jump to #R$C8F8 if it isn't zero yet.
  $C8AF,$04 Reset the counter from *#R$C819.
  $C8B3,$05 Fetch the level and the highest level from *#R$C815, then the rate
. and the time left from *#R$C817.
  $C8B8,$04 Jump to the code for the stage in *#R$C81B, which is a low byte in
. this page.
N $C8BC Fade to the level for holding the note.
@ $C8BC label=PlayChannelThree_Decay
  $C8BC,$04 Fetch the level for holding from *#R$C814.
  $C8C0,$03 Take the rate away from the level.
  $C8C3,$03 Jump to #R$C8E3 unless it has gone past the level for holding.
  $C8C6,$03 Use the level for holding.
  $C8C9,$03 Move on to the next stage, which is at #R$C8E3.
N $C8CC Fade out at the end of the note.
@ $C8CC label=PlayChannelThree_Release
  $C8CC,$03 Take the rate away from the level.
  $C8CF,$02 Jump to #R$C8F2 unless it has gone past zero.
N $C8D1 The note is over. #R$C06D uses this stage to silence the channel.
@ $C8D1 label=PlayChannelThree_Silent
  $C8D1,$02 Set the level to #N$00.
  $C8D3,$04 Use the stage at #R$C8F2 from now on, and jump to #R$C8EF.
N $C8D7 Get louder at the start of the note.
@ $C8D7 label=PlayChannelThree_Attack
  $C8D7,$03 Add the rate to the level.
  $C8DA,$03 Jump to #R$C8E3 if it hasn't reached the highest level.
  $C8DD,$03 Fetch the rate for the next stage from *#R$C811.
  $C8E0,$02 Move on to the next stage, which is at #R$C8BC.
  $C8E2,$01 Use the highest level.
N $C8E3 All of the stages meet here, and this is all that happens while the note
. is held.
@ $C8E3 label=PlayChannelThree_Hold
  $C8E3,$02 Take one off the time left, and jump to #R$C8EE unless it is time to
. fade out.
  $C8E5,$03 Fetch the rate for fading out from *#R$C812.
  $C8E8,$02 Fetch *#R$C813, although nothing uses this.
  $C8EA,$02 Start from the level for holding.
  $C8EC,$02 Move on to the last stage, which is at #R$C8CC.
N $C8EE Store the stage.
@ $C8EE label=PlayChannelThree_SetStage
  $C8EE,$01 Fetch the low byte of the stage.
N $C8EF The silent stage joins in here.
@ $C8EF label=PlayChannelThree_StoreStage
  $C8EF,$03 Write this to *#R$C81B.
N $C8F2 Store the envelope. Once the note is over, this is the only thing which
. happens.
@ $C8F2 label=PlayChannelThree_StoreEnvelope
  $C8F2,$02 Write the rate, the time left and the level back, using the stack.
  $C8F4,$04 Restore the stack pointer from *#R$C587.
N $C8F8 Set the volume of the channel.
@ $C8F8 label=PlayChannelThree_SetVolume
  $C8F8,$02 Choose sound register #N($0A), which is the volume of channel C.
  $C8FA,$03 Fetch the level from *#R$C815.
  $C8FD,$06 Divide this by #N($08), as the sound chip only has #N$10 levels.
  $C903,$03 Call #R$C7E3.
N $C906 Change the pitch, for effects like vibrato.
  $C906,$06 Jump to #R$C90F if *#R$C80C shows that the pitch can change already.
  $C90C,$03 Take one off the delay, and jump to #R$C94C if there is any left.
N $C90F Test if it is time for the next step.
@ $C90F label=PlayChannelThree_ChangePitch
  $C90F,$05 Take one off *#R$C822, and jump to #R$C94C if it isn't zero yet.
  $C914,$04 Reset the counter from *#R$C80D.
  $C918,$06 Fetch the stage, the steps left, the change and the pitch from
. *#R$C81C.
  $C91E,$04 Jump to #R$C949 if there are no steps left.
  $C922,$01 Add the change to the pitch.
  $C923,$02 Take one off the steps left, and jump to #R$C949 if there are more.
  $C925,$04 Move on to the next stage, and jump to #R$C937 if there is one. The
. stages count down.
N $C929 That was the last stage.
  $C929,$02 Go back to stage #N$03.
  $C92B,$06 Jump to #R$C949 if *#R$C80E is zero, so the pitch stays the same
. from now on.
  $C931,$03 Jump to #R$C937 if it is positive, so the changes repeat from this
. pitch.
  $C934,$03 Otherwise go back to the pitch of the note, from *#R$C80F.
N $C937 Fetch the settings for this stage.
@ $C937 label=PlayChannelThree_NextPitchStage
  $C937,$04 Fetch the number of steps from *#R$C800, and stash it on the stack.
  $C93B,$06 Point #REGbc at the change for this stage in *#R$C804.
  $C941,$04 Fetch the change.
  $C945,$02 Move this to #REGde, and put the stage back in #REGc.
  $C947,$02 Restore the number of steps from the stack.
N $C949 Store all of these.
@ $C949 label=PlayChannelThree_StorePitch
  $C949,$03 Write them back to *#R$C81C, using the stack.
N $C94C Set the pitch of the channel.
@ $C94C label=PlayChannelThree_SetPitch
  $C94C,$02 Choose sound register #N($04), which is the pitch of channel C.
  $C94E,$04 Restore the stack pointer from *#R$C587.
  $C952,$06 Fetch the pitch from *#R$C820, and call #R$C7DB.
N $C958 Read some more of the music.
  $C958,$06 Return if *#R$C8A3 shows that this channel has finished.
  $C95E,$04 Switch to the stack for this channel, from *#R$C8A0.
  $C962,$03 Call #R$C120.
  $C965,$04 Write the stack pointer back to *#R$C8A0.
  $C969,$04 Restore the stack pointer from *#R$C587.
  $C96D,$03 Point #REGhl at *#R$C8A2.
  $C970,$02 Take one off this, and return if new notes are being held back.
. Nothing ever does this.
  $C972,$02 Put it back to #N$00. This always is, so the return never happens.
  $C974,$01 Return if there isn't a new note.
N $C975 Start the new note.
  $C975,$02 Set the channel to #N$02.
  $C977,$02 Use a mask of #N($38), which turns the noise off.
  $C979,$03 Point #REGhl at the settings for the note, at *#R$C823.
  $C97C,$03 Jump to #R$C787.

w $C97F Table: Note Pitches
@ $C97F label=Table_NotePitches
D $C97F The pitch for each note, which starts from the G three octaves below the
. one above middle C. There are #N$0C notes in each octave.
  $C97F,$B6,$18

w $CA35 Table: Tunes
@ $CA35 label=Table_Tunes
D $CA35 Where the music for each of the three channels starts. The spare word
. after each tune is missing from the last one.
  $CA35,$08 #N$00: #R$CA7B.
  $CA3D,$08 #N$01: #R$CC39.
  $CA45,$08 #N$02: #R$CDAC.
  $CA4D,$08 #N$03: #R$CE70.
  $CA55,$08 #N$04: #R$CEE6.
  $CA5D,$08 #N$05: #R$CF6E.
  $CA65,$08 #N$06: #R$D003.
  $CA6D,$08 #N$07: #R$D075.
  $CA75,$06 #N$08: #R$D270.

b $CA7B Music: First Fight
@ $CA7B label=Music_FirstFight
D $CA7B Tune #N($00), for a fight against one of the first five opponents.
N $CA7B #TUNE($C0A2,$0280)(first-fight)
N $CA7B Channel one.
  $CA7B,$03 Use the note lengths at #R$CC19.
  $CA7E,$03 Use the envelope at #R$CC07.
  $CA81,$03 Use the pitch changes at #R$CBF8.
N $CA84 The music repeats from here.
  $CA84,$28,$10 Play these notes.
  $CAAC,$03 Play the phrase at #R$CAFB.
  $CAAF,$18,$10 Play these notes.
  $CAC7,$03 Play the phrase at #R$CAFB.
  $CACA,$2E,$10 Play these notes.
  $CAF8,$03 Jump to #R$CA84.
N $CAFB This phrase is called from the music.
  $CAFB,$06,$10 Play these notes.
  $CB01,$01 Return to where this was called.
N $CB02 Channel two.
@ $CB02 label=Music_FirstFight_ChannelTwo
  $CB02,$03 Use the note lengths at #R$CC19.
  $CB05,$03 Use the envelope at #R$CC07.
  $CB08,$03 Use the pitch changes at #R$CBF8.
N $CB0B The music repeats from here.
  $CB0B,$28,$10 Play these notes.
  $CB33,$03 Play the phrase at #R$CB82.
  $CB36,$18,$10 Play these notes.
  $CB4E,$03 Play the phrase at #R$CB82.
  $CB51,$2E,$10 Play these notes.
  $CB7F,$03 Jump to #R$CB0B.
N $CB82 This phrase is called from the music.
  $CB82,$06,$10 Play these notes.
  $CB88,$01 Return to where this was called.
N $CB89 Channel three.
@ $CB89 label=Music_FirstFight_ChannelThree
  $CB89,$03 Use the note lengths at #R$CC19.
  $CB8C,$03 Use the envelope at #R$CC10.
  $CB8F,$03 Use the pitch changes at #R$CBF8.
N $CB92 The music repeats from here.
  $CB92,$02 Play this part #N$03 times.
  $CB94,$03 Play the phrase at #R$CBE5.
  $CB97,$01 The end of the loop.
  $CB98,$4A,$10 Play these notes.
  $CBE2,$03 Jump to #R$CB92.
N $CBE5 This phrase is called from the music.
  $CBE5,$12,$10 Play these notes.
  $CBF7,$01 Return to where this was called.
N $CBF8 Pitch changes, which make the note wobble.
@ $CBF8 label=Music_PitchChanges_Vibrato
  $CBF8,$0F
N $CC07 Envelope, for most of the melodies.
@ $CC07 label=Music_Envelope_Melody
  $CC07,$09
N $CC10 Envelope, for the bass.
@ $CC10 label=Music_Envelope_Bass
  $CC10,$09
N $CC19 Note lengths, in steps of #N$05 frames apart from the last four.
@ $CC19 label=Music_NoteLengths_Fast
  $CC19,$20,$10

b $CC39 Music: Second Fight
@ $CC39 label=Music_SecondFight
D $CC39 Tune #N($01), for a fight against one of the other opponents.
N $CC39 #TUNE($C0A5,$0230)(second-fight)
N $CC39 Channel one.
  $CC39,$03 Use the envelope at #R$CC07.
  $CC3C,$03 Use the pitch changes at #R$CBF8.
  $CC3F,$03 Use the note lengths at #R$CC19.
N $CC42 The music repeats from here.
  $CC42,$60,$10 Play these notes.
  $CCA2,$02 Play this part #N$02 times.
  $CCA4,$08,$10 Play these notes.
  $CCAC,$01 The end of the loop.
  $CCAD,$06,$10 Play these notes.
  $CCB3,$03 Jump to #R$CC42.
N $CCB6 Channel two.
@ $CCB6 label=Music_SecondFight_ChannelTwo
  $CCB6,$03 Use the envelope at #R$CC07.
  $CCB9,$03 Use the pitch changes at #R$CBF8.
  $CCBC,$03 Use the note lengths at #R$CC19.
N $CCBF The music repeats from here.
  $CCBF,$60,$10 Play these notes.
  $CD1F,$02 Play this part #N$02 times.
  $CD21,$08,$10 Play these notes.
  $CD29,$01 The end of the loop.
  $CD2A,$06,$10 Play these notes.
  $CD30,$03 Jump to #R$CCBF.
N $CD33 Channel three.
@ $CD33 label=Music_SecondFight_ChannelThree
  $CD33,$03 Use the envelope at #R$CC10.
  $CD36,$03 Use the pitch changes at #R$CBF8.
  $CD39,$03 Use the note lengths at #R$CC19.
N $CD3C The music repeats from here.
  $CD3C,$02 Play this part #N$02 times.
  $CD3E,$0A,$10 Play these notes.
  $CD48,$01 The end of the loop.
  $CD49,$60,$10 Play these notes.
  $CDA9,$03 Jump to #R$CD3C.

b $CDAC Music: High Scores
@ $CDAC label=Music_HighScores
D $CDAC Tune #N($02), for the high score table.
N $CDAC #TUNE($C0A8,$0140)(high-scores)
N $CDAC Channel one.
  $CDAC,$03 Use the envelope at #R$CC07.
  $CDAF,$03 Use the pitch changes at #R$CBF8.
  $CDB2,$03 Use the note lengths at #R$CC19.
N $CDB5 The music repeats from here.
  $CDB5,$46,$10 Play these notes.
  $CDFB,$03 Jump to #R$CDB5.
N $CDFE Channel two.
@ $CDFE label=Music_HighScores_ChannelTwo
  $CDFE,$03 Use the envelope at #R$CC07.
  $CE01,$03 Use the pitch changes at #R$CBF8.
  $CE04,$03 Use the note lengths at #R$CC19.
N $CE07 The music repeats from here.
  $CE07,$46,$10 Play these notes.
  $CE4D,$03 Jump to #R$CE07.
N $CE50 Channel three.
@ $CE50 label=Music_HighScores_ChannelThree
  $CE50,$03 Use the envelope at #R$CC10.
  $CE53,$03 Use the pitch changes at #R$CBF8.
  $CE56,$03 Use the note lengths at #R$CC19.
N $CE59 The music repeats from here.
  $CE59,$14,$10 Play these notes.
  $CE6D,$03 Jump to #R$CE59.

b $CE70 Music: Win
@ $CE70 label=Music_Win
D $CE70 Tune #N($03), for winning a fight.
E $CE70 View the equivalent data in;
. #LIST
. { #YAKF$72AD }
. LIST#
N $CE70 #TUNE($C0AB,$00BE)(win)
N $CE70 Channel one.
  $CE70,$03 Use the envelope at #R$CC07.
  $CE73,$03 Use the pitch changes at #R$CBF8.
  $CE76,$03 Use the note lengths at #R$CC19.
  $CE79,$1C,$10 Play these notes.
  $CE95,$01 The end of the music for this channel.
N $CE96 Channel two.
@ $CE96 label=Music_Win_ChannelTwo
  $CE96,$03 Use the envelope at #R$CC07.
  $CE99,$03 Use the pitch changes at #R$CBF8.
  $CE9C,$03 Use the note lengths at #R$CC19.
  $CE9F,$1C,$10 Play these notes.
  $CEBB,$01 The end of the music for this channel.
N $CEBC Channel three.
@ $CEBC label=Music_Win_ChannelThree
  $CEBC,$03 Use the envelope at #R$CC10.
  $CEBF,$03 Use the pitch changes at #R$CBF8.
  $CEC2,$03 Use the note lengths at #R$CC19.
  $CEC5,$20,$10 Play these notes.
  $CEE5,$01 The end of the music for this channel.

b $CEE6 Music: Lose
@ $CEE6 label=Music_Lose
D $CEE6 Tune #N($04), for losing a fight.
E $CEE6 View the equivalent data in;
. #LIST
. { #YAKF$72E6 }
. LIST#
N $CEE6 #TUNE($C0AE,$00A7)(lose)
N $CEE6 Channel one.
  $CEE6,$03 Use the envelope at #R$CC07.
  $CEE9,$03 Use the pitch changes at #R$CBF8.
  $CEEC,$03 Use the note lengths at #R$CF4E.
  $CEEF,$1E,$10 Play these notes.
  $CF0D,$01 The end of the music for this channel.
N $CF0E Channel two.
@ $CF0E label=Music_Lose_ChannelTwo
  $CF0E,$03 Use the envelope at #R$CC07.
  $CF11,$03 Use the pitch changes at #R$CBF8.
  $CF14,$03 Use the note lengths at #R$CF4E.
  $CF17,$1E,$10 Play these notes.
  $CF35,$01 The end of the music for this channel.
N $CF36 Channel three.
@ $CF36 label=Music_Lose_ChannelThree
  $CF36,$03 Use the envelope at #R$CC10.
  $CF39,$03 Use the pitch changes at #R$CBF8.
  $CF3C,$03 Use the note lengths at #R$CF4E.
  $CF3F,$0E,$10 Play these notes.
  $CF4D,$01 The end of the music for this channel.
N $CF4E Note lengths, in steps of #N$04 frames. One near the end is #N$03
. instead.
@ $CF4E label=Music_NoteLengths_Faster
  $CF4E,$20,$10

b $CF6E Music: Game Over
@ $CF6E label=Music_GameOver
D $CF6E Tune #N($05), for the end of the game.
N $CF6E #TUNE($C0B1,$00E2)(game-over)
N $CF6E Channel one.
  $CF6E,$03 Use the envelope at #R$CC07.
  $CF71,$03 Use the pitch changes at #R$CBF8.
  $CF74,$03 Use the note lengths at #R$CFE3.
  $CF77,$1C,$10 Play these notes.
  $CF93,$01 The end of the music for this channel.
N $CF94 Channel two.
@ $CF94 label=Music_GameOver_ChannelTwo
  $CF94,$03 Use the envelope at #R$CC07.
  $CF97,$03 Use the pitch changes at #R$CBF8.
  $CF9A,$03 Use the note lengths at #R$CFE3.
  $CF9D,$1C,$10 Play these notes.
  $CFB9,$01 The end of the music for this channel.
N $CFBA Channel three.
@ $CFBA label=Music_GameOver_ChannelThree
  $CFBA,$03 Use the envelope at #R$CC10.
  $CFBD,$03 Use the pitch changes at #R$CBF8.
  $CFC0,$03 Use the note lengths at #R$CFE3.
  $CFC3,$16,$10 Play these notes.
  $CFD9,$03 Use the envelope at #R$CC07.
  $CFDC,$06,$10 Play these notes.
  $CFE2,$01 The end of the music for this channel.
N $CFE3 Note lengths, in steps of #N$06 frames.
@ $CFE3 label=Music_NoteLengths_Slow
  $CFE3,$20,$10

b $D003 Music: Start Stage
@ $D003 label=Music_StartStage
D $D003 Tune #N($06), for the start of a stage.
E $D003 View the equivalent data in;
. #LIST
. { #YAKF$7274 }
. LIST#
N $D003 #TUNE($C0B4,$00DC)(start-stage)
N $D003 Channel one.
  $D003,$03 Use the envelope at #R$CC07.
  $D006,$03 Use the pitch changes at #R$CBF8.
  $D009,$03 Use the note lengths at #R$CFE3.
  $D00C,$1C,$10 Play these notes.
  $D028,$01 The end of the music for this channel.
N $D029 Channel two.
@ $D029 label=Music_StartStage_ChannelTwo
  $D029,$03 Use the envelope at #R$CC07.
  $D02C,$03 Use the pitch changes at #R$CBF8.
  $D02F,$03 Use the note lengths at #R$CFE3.
  $D032,$1C,$10 Play these notes.
  $D04E,$01 The end of the music for this channel.
N $D04F Channel three.
@ $D04F label=Music_StartStage_ChannelThree
  $D04F,$03 Use the envelope at #R$CC07.
  $D052,$03 Use the pitch changes at #R$CBF8.
  $D055,$03 Use the note lengths at #R$CFE3.
  $D058,$1C,$10 Play these notes.
  $D074,$01 The end of the music for this channel.

b $D075 Music: Title Screen
@ $D075 label=Music_TitleScreen
D $D075 Tune #N($07), for the title screen.
N $D075 #TUNE($C0B7,$0721)(title-screen)
N $D075 Channel one.
  $D075,$03 Use the envelope at #R$D126.
  $D078,$03 Use the pitch changes at #R$CBF8.
  $D07B,$03 Use the note lengths at #R$CC19.
N $D07E The music repeats from here.
  $D07E,$40,$10 Play these notes.
  $D0BE,$02 Play this part #N$03 times.
  $D0C0,$06,$10 Play these notes.
  $D0C6,$01 The end of the loop.
  $D0C7,$5C,$10 Play these notes.
  $D123,$03 Jump to #R$D07E.
N $D126 Envelope, for the melody on the title screen.
@ $D126 label=Music_Envelope_TitleScreen
  $D126,$09
N $D12F This phrase is called from the music.
  $D12F,$02 Play this part #N$02 times.
  $D131,$08,$10 Play these notes.
  $D139,$01 The end of the loop.
  $D13A,$01 Return to where this was called.
N $D13B This phrase is called from the music.
  $D13B,$02 Play this part #N$02 times.
  $D13D,$08,$10 Play these notes.
  $D145,$01 The end of the loop.
  $D146,$01 Return to where this was called.
N $D147 This phrase is called from the music.
  $D147,$02 Play this part #N$02 times.
  $D149,$08,$10 Play these notes.
  $D151,$01 The end of the loop.
  $D152,$01 Return to where this was called.
N $D153 Channel two.
@ $D153 label=Music_TitleScreen_ChannelTwo
  $D153,$03 Use the envelope at #R$CC10.
  $D156,$03 Use the pitch changes at #R$CBF8.
  $D159,$03 Use the note lengths at #R$CC19.
N $D15C The music repeats from here.
  $D15C,$03 Play the phrase at #R$D147.
  $D15F,$03 Play the phrase at #R$D13B.
  $D162,$03 Play the phrase at #R$D12F.
  $D165,$08,$10 Play these notes.
  $D16D,$02 Play this part #N$04 times.
  $D16F,$03 Play the phrase at #R$D12F.
  $D172,$01 The end of the loop.
  $D173,$02 Play this part #N$02 times.
  $D175,$03 Play the phrase at #R$D13B.
  $D178,$01 The end of the loop.
  $D179,$02 Play this part #N$02 times.
  $D17B,$03 Play the phrase at #R$D12F.
  $D17E,$01 The end of the loop.
  $D17F,$03 Play the phrase at #R$D147.
  $D182,$03 Play the phrase at #R$D13B.
  $D185,$03 Play the phrase at #R$D12F.
  $D188,$04,$10 Play these notes.
  $D18C,$02 Play this part #N$03 times.
  $D18E,$04,$10 Play these notes.
  $D192,$01 The end of the loop.
  $D193,$02 Play this part #N$03 times.
  $D195,$03 Play the phrase at #R$D12F.
  $D198,$01 The end of the loop.
  $D199,$10,$10 Play these notes.
  $D1A9,$02 Play this part #N$02 times.
  $D1AB,$03 Play the phrase at #R$D13B.
  $D1AE,$01 The end of the loop.
  $D1AF,$02 Play this part #N$02 times.
  $D1B1,$03 Play the phrase at #R$D12F.
  $D1B4,$01 The end of the loop.
  $D1B5,$03 Play the phrase at #R$D147.
  $D1B8,$03 Play the phrase at #R$D13B.
  $D1BB,$02 Play this part #N$06 times.
  $D1BD,$04,$10 Play these notes.
  $D1C1,$01 The end of the loop.
  $D1C2,$04,$10 Play these notes.
  $D1C6,$03 Jump to #R$D15C.
N $D1C9 This phrase is called from the music.
  $D1C9,$02 Play this part #N$04 times.
  $D1CB,$04,$10 Play these notes.
  $D1CF,$01 The end of the loop.
  $D1D0,$01 Return to where this was called.
N $D1D1 This phrase is called from the music.
  $D1D1,$02 Play this part #N$04 times.
  $D1D3,$04,$10 Play these notes.
  $D1D7,$01 The end of the loop.
  $D1D8,$01 Return to where this was called.
N $D1D9 This phrase is called from the music.
  $D1D9,$02 Play this part #N$04 times.
  $D1DB,$04,$10 Play these notes.
  $D1DF,$01 The end of the loop.
  $D1E0,$01 Return to where this was called.
N $D1E1 Channel three.
@ $D1E1 label=Music_TitleScreen_ChannelThree
  $D1E1,$03 Use the envelope at #R$CC10.
  $D1E4,$03 Use the pitch changes at #R$CBF8.
  $D1E7,$03 Use the note lengths at #R$CC19.
N $D1EA The music repeats from here.
  $D1EA,$03 Play the phrase at #R$D1D9.
  $D1ED,$03 Play the phrase at #R$D1D1.
  $D1F0,$03 Play the phrase at #R$D1C9.
  $D1F3,$08,$10 Play these notes.
  $D1FB,$02 Play this part #N$04 times.
  $D1FD,$03 Play the phrase at #R$D1C9.
  $D200,$01 The end of the loop.
  $D201,$02 Play this part #N$02 times.
  $D203,$03 Play the phrase at #R$D1D1.
  $D206,$01 The end of the loop.
  $D207,$02 Play this part #N$02 times.
  $D209,$03 Play the phrase at #R$D1C9.
  $D20C,$01 The end of the loop.
  $D20D,$03 Play the phrase at #R$D1D9.
  $D210,$03 Play the phrase at #R$D1D1.
  $D213,$03 Play the phrase at #R$D1C9.
  $D216,$04,$10 Play these notes.
  $D21A,$02 Play this part #N$03 times.
  $D21C,$04,$10 Play these notes.
  $D220,$01 The end of the loop.
  $D221,$02 Play this part #N$03 times.
  $D223,$03 Play the phrase at #R$D1C9.
  $D226,$01 The end of the loop.
  $D227,$10,$10 Play these notes.
  $D237,$02 Play this part #N$02 times.
  $D239,$03 Play the phrase at #R$D1D1.
  $D23C,$01 The end of the loop.
  $D23D,$02 Play this part #N$02 times.
  $D23F,$03 Play the phrase at #R$D1C9.
  $D242,$01 The end of the loop.
  $D243,$03 Play the phrase at #R$D1D9.
  $D246,$03 Play the phrase at #R$D1D1.
  $D249,$1A,$10 Play these notes.
  $D263,$03 Jump to #R$D1EA.
N $D266 This phrase is called from the music.
  $D266,$03 Use the pitch changes at #R$D2C1.
  $D269,$03 Use the envelope at #R$CC10.
  $D26C,$03 Use the note lengths at #R$CF4E.
  $D26F,$01 Return to where this was called.

b $D270 Music: Low Energy
@ $D270 label=Music_LowEnergy
D $D270 Tune #N($08), for when the player has #N$03 units of energy left.
N $D270 #TUNE($C0BA,$0180)(low-energy)
N $D270 Channel one.
  $D270,$03 Play the phrase at #R$D266.
N $D273 The music repeats from here.
  $D273,$18,$10 Play these notes.
  $D28B,$03 Jump to #R$D273.
N $D28E Channel two.
@ $D28E label=Music_LowEnergy_ChannelTwo
  $D28E,$03 Play the phrase at #R$D266.
N $D291 The music repeats from here.
  $D291,$18,$10 Play these notes.
  $D2A9,$03 Jump to #R$D291.
N $D2AC Channel three.
@ $D2AC label=Music_LowEnergy_ChannelThree
  $D2AC,$03 Use the envelope at #R$CC10.
  $D2AF,$03 Use the pitch changes at #R$CBF8.
  $D2B2,$03 Use the note lengths at #R$CFE3.
N $D2B5 The music repeats from here.
  $D2B5,$03 Play the phrase at #R$CBE5.
  $D2B8,$03 Play the phrase at #R$CBE5.
  $D2BB,$03 Use the note lengths at #R$CC19.
  $D2BE,$03 Jump to #R$D2B5.
N $D2C1 Pitch changes, for the melody when the player has low energy.
@ $D2C1 label=Music_PitchChanges_LowEnergy
  $D2C1,$0F

s $D2D0
  $D2D0,$0BD8

s $DEA8 Saved Loading Screen
@ $DEA8 label=SavedLoadingScreen
D $DEA8 #R$A991@main(TitleScreen) copies the loading screen here, to show again
. as the title screen.
  $DEA8,$1B00

s $F9A8
  $F9A8,$0658
