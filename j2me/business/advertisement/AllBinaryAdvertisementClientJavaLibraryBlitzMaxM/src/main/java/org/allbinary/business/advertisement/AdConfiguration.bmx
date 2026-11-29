' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses Direction GameState

Type AdConfiguration Extends JObject
    Field INNERACTIVE:String
    Field LEADBOLT:String
    Field ADMOB:String
    

    Method jinit_AdConfiguration:AdConfiguration(advertIdArray:Object[])
        Self.INNERACTIVE = String(advertIdArray[0])
        Self.ADMOB = String(advertIdArray[1])
        Self.LEADBOLT = String(advertIdArray[2])
        Return Self
    End Method
    

    Method getValidAdSpots:Direction[]()
        Return New Direction[0]
    End Method
    

    Method process(gameState_l:GameState)
    End Method
    

    Method processDemo(state:Int)
    End Method
    

    Method setShowAds()
    End Method
    

    Method setToggleAds(showAds:Int)
    End Method
    

    Method isShowAds:Int()
        Return True
    End Method
End Type

Type AdConfiguration_S
    Global jinst:AdConfiguration_S

    Function jc:AdConfiguration_S()
        If jinst = Null Then
            jinst = New AdConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

