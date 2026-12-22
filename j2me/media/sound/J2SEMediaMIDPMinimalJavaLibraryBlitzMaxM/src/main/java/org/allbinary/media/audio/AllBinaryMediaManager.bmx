' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings ProgressCanvasFactory Sounds SoundsFactoryInterface Exception TsUtil Manager Features GameFeatureFactory NoPlayer ResourceUtil InputStream BufferedInputStream PCClipWavPlayer ByteArrayInputStream NullUtil AudioContentTypeDataFactory Player MediaException IOException

Type AllBinaryMediaManager Extends JObject
    

    Method jinit_AllBinaryMediaManager:AllBinaryMediaManager()
        Return Self
    End Method
End Type

Type AllBinaryMediaManager_S
    Global jinst:AllBinaryMediaManager_S
    Field THIS:String
    Field CREATE_PLAYER:String

    Function jc:AllBinaryMediaManager_S()
        If jinst = Null Then
            jinst = New AllBinaryMediaManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.THIS = "AllBinaryMediaManagerPC"
        Self.CREATE_PLAYER = "createPlayer"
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
        If ((resource <> Null) And (Manager_S.jc().TONE_DEVICE_LOCATOR <> Null)) And (resource).StartsWith(Manager_S.jc().TONE_DEVICE_LOCATOR) Then
            Local jhaN77518:ByteArrayInputStream = New ByteArrayInputStream.jinit_ByteArrayInputStream(NullUtil_S.getInstance().NULL_BYTE_ARRAY); Return AllBinaryMediaManager_S.createPlayerFromInputStream(jhaN77518, AudioContentTypeDataFactory_S.getInstance().MIME_AUDIO_TONE.getName())
        ElseIf Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            Try
                Local inputStream_l:InputStream = ResourceUtil_S.getInstance().getResourceAsStream(resource)
                Local bufferedInputStream_l:BufferedInputStream = New BufferedInputStream.jinit_BufferedInputStream(inputStream_l)
                Return New PCClipWavPlayer.jinit_PCClipWavPlayer(bufferedInputStream_l)
            Catch e:Exception
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Local commonString:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonString.EXCEPTION_t, AllBinaryMediaManager_S.jc().THIS, AllBinaryMediaManager_S.jc().CREATE_PLAYER, e)
                Return NoPlayer_S.jc().NO_PLAYER
            End Try
        Else
            Return NoPlayer_S.jc().NO_PLAYER
        End If
        Return Null
    End Function
    

    Function createPlayerFromInputStream:Player(stream:InputStream, type_:String)
        Throw New MediaException.jinit_MediaException("No Impl")
    End Function
    

    Function playTone(frequency:Int, time:Int, volume:Int)
        Throw New MediaException.jinit_MediaException("No Impl")
    End Function
    

    Function isInitialized:Int()
        Return True
    End Function
End Type

