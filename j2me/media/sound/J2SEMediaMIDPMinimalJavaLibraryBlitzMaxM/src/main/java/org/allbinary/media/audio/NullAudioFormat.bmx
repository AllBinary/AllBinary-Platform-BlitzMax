' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses AudioFormat

Type NullAudioFormat Extends JObject

    Method jinit_NullAudioFormat:NullAudioFormat()
        Return Self
    End Method
End Type

Type NullAudioFormat_S
    Global jinst:NullAudioFormat_S
    Field NULL_AUDIO_FORMAT:AudioFormat

    Function jc:NullAudioFormat_S()
        If jinst = Null Then
            jinst = New NullAudioFormat_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_AUDIO_FORMAT = New AudioFormat.jinit_AudioFormat(AudioFormat_S.jc().Encoding.PCM_UNSIGNED, 0.0:Float, 0, 0, 0, 0.0:Float, False)
    End Method
End Type

