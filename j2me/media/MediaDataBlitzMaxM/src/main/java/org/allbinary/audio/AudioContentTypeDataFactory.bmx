' Generated Code Do Not Modify
' package org.allbinary.audio
' juses AudioContentTypeData

Type AudioContentTypeDataFactory Extends JObject
    Field MIME_AUDIO_TONE:AudioContentTypeData
    Field MIME_AUDIO_AMR:AudioContentTypeData
    Field MIME_AUDIO_AMR_WB:AudioContentTypeData
    Field MIME_AUDIO_WAV:AudioContentTypeData
    Field MIME_AUDIO_MIDI:AudioContentTypeData
    Field MIME_AUDIO_SP_MIDI:AudioContentTypeData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AudioContentTypeDataFactory()
        Self.MIME_AUDIO_TONE = New AudioContentTypeData.jinit_AudioContentTypeData("audio/x-tone-seq")
        Self.MIME_AUDIO_AMR = New AudioContentTypeData.jinit_AudioContentTypeData("audio/amr")
        Self.MIME_AUDIO_AMR_WB = New AudioContentTypeData.jinit_AudioContentTypeData("audio/amr-wb")
        Self.MIME_AUDIO_WAV = New AudioContentTypeData.jinit_AudioContentTypeData("audio/x-wav")
        Self.MIME_AUDIO_MIDI = New AudioContentTypeData.jinit_AudioContentTypeData("audio/midi")
        Self.MIME_AUDIO_SP_MIDI = New AudioContentTypeData.jinit_AudioContentTypeData("audio/sp-midi")
    End Method
    

    Method jinit_AudioContentTypeDataFactory:AudioContentTypeDataFactory()
        Self.jfields_AudioContentTypeDataFactory()
        Return Self
    End Method
End Type

Type AudioContentTypeDataFactory_S
    Global jinst:AudioContentTypeDataFactory_S
    Field instance:AudioContentTypeDataFactory

    Function jc:AudioContentTypeDataFactory_S()
        If jinst = Null Then
            jinst = New AudioContentTypeDataFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AudioContentTypeDataFactory.jinit_AudioContentTypeDataFactory()
    End Method
    

    Function getInstance:AudioContentTypeDataFactory()
        Return AudioContentTypeDataFactory_S.jc().instance
    End Function
End Type

