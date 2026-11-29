' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses

Type SoundStrings Extends JObject
    Field STOP_ALL:String
    Field CLOSE_ALL:String
    Field SOUND:String
    Field INIT_SOUND:String
    Field STOPPING_SOUND:String
    Field CLOSING_SOUND:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SoundStrings()
        Self.STOP_ALL = "stopAll"
        Self.CLOSE_ALL = "closeAll"
        Self.SOUND = " Sound: "
        Self.INIT_SOUND = "Initializing Sound: "
        Self.STOPPING_SOUND = "Stopping Sound: "
        Self.CLOSING_SOUND = "Closing Sound: "
    End Method

    Method jinit_SoundStrings:SoundStrings()
        Self.jfields_SoundStrings()
        Return Self
    End Method
End Type

Type SoundStrings_S
    Global jinst:SoundStrings_S
    Field instance:SoundStrings

    Function jc:SoundStrings_S()
        If jinst = Null Then
            jinst = New SoundStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SoundStrings.jinit_SoundStrings()
    End Method
    

    Function getInstance:SoundStrings()
        Return SoundStrings_S.jc().instance
    End Function
End Type

