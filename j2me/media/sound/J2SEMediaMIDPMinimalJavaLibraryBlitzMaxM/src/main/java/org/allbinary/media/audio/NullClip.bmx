' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Clip NullJ2SEControl BooleanControl AudioFormat LineUnavailableException AudioInputStream IOException NullAudioFormat DataLine_Info Control Control_Type LineListener

Type NullClip Extends JObject Implements Clip

    Method jinit_NullClip:NullClip()
        Return Self
    End Method
    

    Method open(format:AudioFormat, data:Int[], offset:Int, bufferSize:Int)
    End Method
    

    Method open(stream:AudioInputStream)
    End Method
    

    Method getFrameLength:Int()
        Return 0
    End Method
    

    Method getMicrosecondLength:Long()
        Return 0:Long
    End Method
    

    Method setFramePosition(frames:Int)
    End Method
    

    Method setMicrosecondPosition(microseconds:Long)
    End Method
    

    Method setLoopPoints(start:Int, end_:Int)
    End Method
    

    Method loop(count:Int)
    End Method
    

    Method drain()
    End Method
    

    Method flush()
    End Method
    

    Method start()
    End Method
    

    Method stop()
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
    

    Method isActive:Int()
        Return False
    End Method
    

    Method getFormat:AudioFormat()
        Return NullAudioFormat_S.jc().NULL_AUDIO_FORMAT
    End Method
    

    Method getBufferSize:Int()
        Return 0
    End Method
    

    Method available:Int()
        Return 0
    End Method
    

    Method getFramePosition:Int()
        Return 0
    End Method
    

    Method getLongFramePosition:Long()
        Return 0:Long
    End Method
    

    Method getMicrosecondPosition:Long()
        Return 0:Long
    End Method
    

    Method getLevel:Float()
        Return 0.0:Float
    End Method
    

    Method getLineInfo:DataLine_Info()
        Return New DataLine_Info.jinit_DataLine_Info(JR.className(Self), NullAudioFormat_S.jc().NULL_AUDIO_FORMAT)
    End Method
    

    Method open()
    End Method
    

    Method close()
    End Method
    

    Method isOpen:Int()
        Return False
    End Method
    

    Method getControls:Control[]()
        Return New Control[0]
    End Method
    

    Method isControlSupported:Int(control_l:Control_Type)
        Return False
    End Method
    

    Method getControl:Control(control_l:Control_Type)
        Return NullClip_S.jc().NULL_CONTROL
    End Method
    

    Method addLineListener(listener:LineListener)
    End Method
    

    Method removeLineListener(listener:LineListener)
    End Method
End Type

Type NullClip_S
    Global jinst:NullClip_S
    Field NULL_CONTROL:NullJ2SEControl

    Function jc:NullClip_S()
        If jinst = Null Then
            jinst = New NullClip_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CONTROL = New NullJ2SEControl.jinit_NullJ2SEControl(BooleanControl_S.jc().Type_.MUTE)
    End Method
End Type

