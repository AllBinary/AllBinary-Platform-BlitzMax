' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses AdConfiguration Advertisements ForcedLogUtil EventStrings AllBinaryEventObject GameState GameType Exception

Type GameAdStateBase Extends JObject
    Field adConfigurationP:AdConfiguration
    Field advertisementsP:Advertisements
    Field okayToShowAdsP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameAdStateBase()
        Self.advertisementsP = New Advertisements.jinit_Advertisements()
    End Method
    

    Method jinit_GameAdStateBase:GameAdStateBase(adConfiguration_l:AdConfiguration)
        Self.jfields_GameAdStateBase()
        Self.adConfigurationP = adConfiguration_l
        Return Self
    End Method
    

    Method initViewArray(viewArray:Object[])
    End Method
    

    Method onStart(anyType:Object)
        Self.init()
    End Method
    

    Method init()
    End Method
    

    Method isShowingAtLocation:Int(location:Int)
        Return False
    End Method
    

    Method isShowingAt:Int()
        Return False
    End Method
    

    Method show()
    End Method
    

    Method hide()
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method processAdState(gameState_l:GameState, gameType_l:GameType)
    End Method
    

    Method processPageAdState()
    End Method
    

    Method playingAdState()
    End Method
    

    Method playingAdStateWH(width:Int, height:Int)
    End Method
    

    Method notPlayingAdState()
    End Method
    

    Method setGameIsReady(gameIsReady:Int)
    End Method
    

    Method isGameIsReady:Int()
        Return False
    End Method
    

    Method getAdvertisements:Advertisements()
        Return Self.advertisementsP
    End Method
    

    Method getAdConfiguration:AdConfiguration()
        Return Self.adConfigurationP
    End Method
    

    Method isOkayToShowPageAd:Int()
        Return False
    End Method
    

    Method setOkayToShowAds(okayToShowAds:Int)
        Self.okayToShowAdsP = okayToShowAds
    End Method
    

    Method isOkayToShowAds:Int()
        Return Self.okayToShowAdsP
    End Method
    

    Method isEnabled:Int()
        Return False
    End Method
End Type

Type GameAdStateBase_S
    Global jinst:GameAdStateBase_S

    Function jc:GameAdStateBase_S()
        If jinst = Null Then
            jinst = New GameAdStateBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

