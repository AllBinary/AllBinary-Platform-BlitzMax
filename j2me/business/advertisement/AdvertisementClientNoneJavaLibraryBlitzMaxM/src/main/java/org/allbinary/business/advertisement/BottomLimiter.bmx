' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses DisplayInfoSingleton GameAdStateFactory GameAdState

Type BottomLimiter Extends JObject
    Field bottom_BottomLimiter:Int
    Field deltaY_BottomLimiter:Int
    Field lower_BottomLimiter:Int
    Field higher_BottomLimiter:Int
    

    Method jinit_BottomLimiter:BottomLimiter()
        Return Self
    End Method
    

    Method init(lower:Int, higher:Int)
        Self.lower_BottomLimiter = lower
        Self.higher_BottomLimiter = higher
    End Method
    

    Method update()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local gameAdState_l:GameAdState = GameAdStateFactory_S.getInstance().getCurrentInstance()
        If gameAdState_l.isShowingAt() Then
            Self.deltaY_BottomLimiter = Self.higher_BottomLimiter
        Else
            Self.deltaY_BottomLimiter = Self.lower_BottomLimiter
        End If
        Self.bottom_BottomLimiter = displayInfo.getLastHeight() - Self.deltaY_BottomLimiter
    End Method
    

    Method getDeltaY:Int()
        Return Self.deltaY_BottomLimiter
    End Method
    

    Method getBottom:Int()
        Return Self.bottom_BottomLimiter
    End Method
End Type

Type BottomLimiter_S
    Global jinst:BottomLimiter_S
    Field instance:BottomLimiter

    Function jc:BottomLimiter_S()
        If jinst = Null Then
            jinst = New BottomLimiter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BottomLimiter.jinit_BottomLimiter()
    End Method
    

    Function getInstance:BottomLimiter()
        Return BottomLimiter_S.jc().instance
    End Function
End Type

