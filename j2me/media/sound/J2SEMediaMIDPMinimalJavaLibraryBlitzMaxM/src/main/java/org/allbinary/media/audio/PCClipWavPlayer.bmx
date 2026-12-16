' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses BasicPlayer LineListener LogUtil AudioInputStream Clip ByteArrayInputStream NullUtil NullAudioFormat NullClip AudioSystem Exception RuntimeException InputStream MusicThreadPool ARunnable PreLogUtil StringUtil MediaException NullControl Control FloatControl JMath IllegalArgumentException LineEvent PlayerListener

Type PCClipWavPlayer Extends BasicPlayer Implements LineListener
    Field logUtil_t:LogUtil
    Field audioInputStream_PCClipWavPlayer_t:AudioInputStream
    Field clip_PCClipWavPlayer_t:Clip

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PCClipWavPlayer()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PCClipWavPlayer:PCClipWavPlayer(inputStream_l:InputStream)
        Self.jinit_BasicPlayer()
        Self.jfields_PCClipWavPlayer()
        Local audioInputStream_l:AudioInputStream = New AudioInputStream.jinit_AudioInputStream(New ByteArrayInputStream.jinit_ByteArrayInputStream(NullUtil_S.getInstance().NULL_BYTE_ARRAY), NullAudioFormat_S.jc().NULL_AUDIO_FORMAT, 0)
        Local clip_l:Clip = New NullClip.jinit_NullClip()
        Try
            audioInputStream_l = AudioInputStream(AudioSystem_S.getAudioInputStream(inputStream_l))
            clip_l = Self.create(audioInputStream_l)
            If clip_l = Null Then
                Self.logUtil_t.put("Clip was null", Self, Self.commonStrings_t.CONSTRUCTOR_t, New Exception.jinit_Exception())
                Throw New RuntimeException.jinit_RuntimeException()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
        End Try
        Self.audioInputStream_PCClipWavPlayer_t = audioInputStream_l
        Self.clip_PCClipWavPlayer_t = clip_l
        Return Self
    End Method
    

    Method close()
        MusicThreadPool_S.getInstance().runTask(New PCClipWavPlayer_j1.jinit_PCClipWavPlayer_j1(Self))
    End Method
    

    Method close2()
        Self.clip_PCClipWavPlayer_t.drain()
        Self.clip_PCClipWavPlayer_t.flush()
        Self.clip_PCClipWavPlayer_t.close()
    End Method
    

    Method getContentType:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method start()
        MusicThreadPool_S.getInstance().runTask(New PCClipWavPlayer_j2.jinit_PCClipWavPlayer_j2(Self))
    End Method
    

    Method start2()
        Self.clip_PCClipWavPlayer_t.setFramePosition(0)
        Self.clip_PCClipWavPlayer_t.loop(Self.getLoopCount())
        Self.clip_PCClipWavPlayer_t.start()
        Super.start()
    End Method
    

    Method create:Clip(audioInputStream_l:AudioInputStream)
        Local clip_l:Clip = Clip(AudioSystem_S.getClip())
        clip_l.addLineListener(Self)
        clip_l.open(audioInputStream_l)
        Return clip_l
    End Method
    

    Method stop()
        MusicThreadPool_S.getInstance().runTask(New PCClipWavPlayer_j3.jinit_PCClipWavPlayer_j3(Self))
    End Method
    

    Method stop2()
        Self.clip_PCClipWavPlayer_t.stop()
        Super.stop()
    End Method
    

    Method getControl:Control(controlType:String)
        Return New NullControl.jinit_NullControl()
    End Method
    

    Method getControls:Control[]()
        Return New Control[0]
    End Method
    

    Method setVolume(leftVolume:Int, rightVolume:Int)
        Self.setVolumeF((Float(leftVolume)) / 100.0:Float)
    End Method
    

    Method getVolume:Float()
        Local masterGainFloatControl:FloatControl = FloatControl(Self.clip_PCClipWavPlayer_t.getControl(FloatControl_S.jc().Type_.MASTER_GAIN))
        Return Float(JMath_S.pow(10.0:Float, masterGainFloatControl.getValue() / 20.0:Float))
    End Method
    

    Method setVolumeF(volume:Float)
        If (volume < 0.0:Float) Or (volume > 1.0:Float) Then
            Throw New IllegalArgumentException.jinit_IllegalArgumentException("Volume: " + JR.fstr(volume))
        End If
        Local masterGainFloatControl:FloatControl = FloatControl(Self.clip_PCClipWavPlayer_t.getControl(FloatControl_S.jc().Type_.MASTER_GAIN))
        masterGainFloatControl.setValue(20.0:Float * Float(JMath_S.log10(volume)))
    End Method
    

    Method getDuration:Long()
        Return (Self.clip_PCClipWavPlayer_t.getMicrosecondLength() / 1000:Long)
    End Method
    

    Method update(event:LineEvent)
        If event.getType().equals(LineEvent_S.jc().Type_.STOP) Then
            Local size:Int = Self.listenersList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local listener:PlayerListener = PlayerListener(Self.listenersList.get(size))
                listener.playerUpdate(Self, PlayerListener_S.jc().END_OF_MEDIA, Null)
                    index :+ 1
                Wend
            End If
        End If
    End Method
End Type

Type PCClipWavPlayer_S
    Global jinst:PCClipWavPlayer_S

    Function jc:PCClipWavPlayer_S()
        If jinst = Null Then
            jinst = New PCClipWavPlayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type PCClipWavPlayer_j1 Extends ARunnable
    Field jouter:PCClipWavPlayer

    Method jinit_PCClipWavPlayer_j1:PCClipWavPlayer_j1(jouter:PCClipWavPlayer)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Try
                    Self.jouter.close2()
                Catch e:Exception
                    PreLogUtil_S.putOE(Self.jouter.commonStrings_t.EXCEPTION_t, Self, Self.jouter.commonStrings_t.PROCESS_t, e)
                End Try
            End Method
End Type

Type PCClipWavPlayer_j2 Extends ARunnable
    Field jouter:PCClipWavPlayer

    Method jinit_PCClipWavPlayer_j2:PCClipWavPlayer_j2(jouter:PCClipWavPlayer)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Try
                    Self.jouter.start2()
                Catch e:Exception
                    PreLogUtil_S.putOE(Self.jouter.commonStrings_t.EXCEPTION_t, Self, Self.jouter.commonStrings_t.PROCESS_t, e)
                End Try
            End Method
End Type

Type PCClipWavPlayer_j3 Extends ARunnable
    Field jouter:PCClipWavPlayer

    Method jinit_PCClipWavPlayer_j3:PCClipWavPlayer_j3(jouter:PCClipWavPlayer)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Try
                    Self.jouter.stop2()
                Catch e:Exception
                    PreLogUtil_S.putOE(Self.jouter.commonStrings_t.EXCEPTION_t, Self, Self.jouter.commonStrings_t.PROCESS_t, e)
                End Try
            End Method
End Type

