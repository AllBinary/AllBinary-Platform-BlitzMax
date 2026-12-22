' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings ProgressCanvasFactory Sounds SoundsFactoryInterface Exception TsUtil NoPlayer Player InputStream StringUtil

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
        Self.THIS = "AllBinaryMediaManagerNoMediaMIDP1"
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
    

    Function createPlayerFromInputStream:Player(stream:InputStream, type_:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonString:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonString.START, AllBinaryMediaManager_S.jc().THIS, "creatPlayer(InputStream)")
        Return jcast_AllBinaryMediaManager_player(NoPlayer_S.jc().NO_PLAYER)
    End Function
    

    Function createPlayer:Player(locator:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonString:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonString.START, AllBinaryMediaManager_S.jc().THIS, "creatPlayer(locator)")
        Return jcast_AllBinaryMediaManager_player(NoPlayer_S.jc().NO_PLAYER)
    End Function
    

    Function playTone(frequency:Int, time:Int, volume:Int)
    End Function
    

    Function getSupportedContentTypes:String[](protocol:String)
        Return StringUtil_S.getInstance().getArrayInstance()
    End Function
    

    Function getSupportedProtocols:String[](content_type:String)
        Return StringUtil_S.getInstance().getArrayInstance()
    End Function
End Type

Function jcast_AllBinaryMediaManager_player:Player(o:Object)
    Return Player(o)
End Function

