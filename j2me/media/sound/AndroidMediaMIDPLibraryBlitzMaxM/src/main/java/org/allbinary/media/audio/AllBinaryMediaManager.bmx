' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings ProgressCanvasFactory TsUtil Sounds SoundsFactoryInterface Exception Sound Player AndroidMediaPlayerWrapper PlayerComposite MediaPlayerUtil Features GameFeatureFactory NoPlayer CommonLabels MediaException InputStream IOException

Type AllBinaryMediaManager Extends JObject
    

    Method jinit_AllBinaryMediaManager:AllBinaryMediaManager()
        Return Self
    End Method
End Type

Type AllBinaryMediaManager_S
    Global jinst:AllBinaryMediaManager_S
    Field THIS:String
    Field mostUsedTotal:Int

    Function jc:AllBinaryMediaManager_S()
        If jinst = Null Then
            jinst = New AllBinaryMediaManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.THIS = "AllBinaryMediaManagerAndroid"
        Self.mostUsedTotal = 0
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
        AllBinaryMediaManager_S.shutdown(soundsFactoryInterface_l)
        ProgressCanvasFactory_S.getInstance().addNormalPortion(50, "Media Manager")
        TsUtil_S.getInstance().gc()
        New Sounds.jinit_Sounds(soundsFactoryInterface_l).init()
        logUtil_l.putF(commonString.END_, AllBinaryMediaManager_S.jc().THIS, commonString.INIT)
    End Function
    

    Function shutdown(soundsFactoryInterface_l:SoundsFactoryInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonString:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonString.START, AllBinaryMediaManager_S.jc().THIS, "shutdown")
        If soundsFactoryInterface_l.isInitialized() Then
            New Sounds.jinit_Sounds(soundsFactoryInterface_l).stopAll()
            Local soundInterfaceArray:Sound[] = soundsFactoryInterface_l.getSoundInterfaceArray()
            Local player_l:Player
            Local player2:Player
            Local androidMediaPlayerWrapper_l:AndroidMediaPlayerWrapper
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < soundInterfaceArray.Length
                If soundInterfaceArray[i] <> Null Then
                    player_l = soundInterfaceArray[i].getPlayerP()
                    If player_l <> Null Then
                        player2 = (PlayerComposite(player_l)).getPlayerP()
                        If (AndroidMediaPlayerWrapper(player2) <> Null) Then
                            androidMediaPlayerWrapper_l = AndroidMediaPlayerWrapper(player2)
                            MediaPlayerUtil_S.getInstance().waitForMediaPlayer(androidMediaPlayerWrapper_l.getMediaPlayer())
                        Else
                            Throw New Exception.jinit_Exception("Unknown Property Player: " + JR.className(player_l))
                        End If
                    End If
                End If
                    i :+ 1
                Wend
            End If
            New Sounds.jinit_Sounds(soundsFactoryInterface_l).closeAll()
            TsUtil_S.getInstance().gc()
            soundsFactoryInterface_l.setInitialized(False)
            AllBinaryMediaManager_S.jc().mostUsedTotal = 0
        End If
        logUtil_l.putF(commonString.START, AllBinaryMediaManager_S.jc().THIS, "shutdown")
    End Function
    

    Function createPlayer:Player(resource:String)
        AllBinaryMediaManager_S.jc().mostUsedTotal :+ 1
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            Try
                Return New AndroidMediaPlayerWrapper.jinit_AndroidMediaPlayerWrapper(resource)
            Catch e:Exception
                logUtil_l.put(("Could not create AndroidMediaPlayerWrapper using NoPlayer at " + CommonLabels_S.getInstance().TOTAL_LABEL) + String(AllBinaryMediaManager_S.jc().mostUsedTotal), AllBinaryMediaManager_S.jc().THIS, "createPlayer", e)
                Return NoPlayer_S.jc().NO_PLAYER
            End Try
        Else
            Return NoPlayer_S.jc().NO_PLAYER
        End If
        Return Null
    End Function
    

    Function createPlayerFromInputStream:Player(stream:InputStream, type_:String)
        Throw New MediaException.jinit_MediaException("No Input Stream Player")
    End Function
    

    Function playTone(frequency:Int, time:Int, volume:Int)
        Throw New MediaException.jinit_MediaException("No Tone Player")
    End Function
    

    Function isInitialized:Int()
        Return True
    End Function
End Type

