' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings ProgressCanvasFactory Sounds SoundsFactoryInterface Exception TsUtil Features GameFeatureFactory NoPlayer Manager ResourceUtil InputStream MIDPUtil AudioContentTypeDataFactory Player MediaException

Type AllBinaryMediaManager Extends JObject
    

    Method jinit_AllBinaryMediaManager:AllBinaryMediaManager()
        Return Self
    End Method
End Type

Type AllBinaryMediaManager_S
    Global jinst:AllBinaryMediaManager_S
    Field THIS:String

    Function jc:AllBinaryMediaManager_S()
        If jinst = Null Then
            jinst = New AllBinaryMediaManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.THIS = "AllBinaryMediaManagerNoMIPD2"
    End Method
    

    Function isMuted:Int()
        Return False
    End Function
    

    Function setMuted(aMuted:Int)
    End Function
    

    Function update:Int()
        Return True
    End Function
    

    Function init(soundsFactoryInterface_l:SoundsFactoryInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonString:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonString.START, AllBinaryMediaManager_S.jc().THIS, commonString.INIT)
        ProgressCanvasFactory_S.getInstance().addNormalPortion(50, "Media Manager")
        New Sounds.jinit_Sounds(soundsFactoryInterface_l).init()
    End Function
    

    Function shutdown(soundsFactoryInterface_l:SoundsFactoryInterface)
        New Sounds.jinit_Sounds(soundsFactoryInterface_l).stopAll()
        New Sounds.jinit_Sounds(soundsFactoryInterface_l).closeAll()
        TsUtil_S.getInstance().gc()
    End Function
    

    Function createPlayer:Player(resource:String)
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            If TsUtil_S.getInstance().compareTo(resource, Manager_S.jc().TONE_DEVICE_LOCATOR) = 0 Then
                Return Manager_S.createPlayer(resource)
            Else
                Local inputStream_l:InputStream = ResourceUtil_S.getInstance().getResourceAsStream(resource)
                Return MIDPUtil_S.getInstance().createPlayerFromInputStream(inputStream_l, AudioContentTypeDataFactory_S.getInstance().MIME_AUDIO_WAV.getName())
            End If
        Else
            Return NoPlayer_S.jc().NO_PLAYER
        End If
        Return Null
    End Function
    

    Function playTone(frequency:Int, time:Int, volume:Int)
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            Manager_S.playTone(frequency, time, volume)
        End If
    End Function
End Type

