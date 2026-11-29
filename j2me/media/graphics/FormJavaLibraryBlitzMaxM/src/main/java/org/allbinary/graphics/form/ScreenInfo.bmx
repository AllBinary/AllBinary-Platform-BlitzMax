' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses

Type ScreenInfo Extends JObject
    Field SMALL_WIDTH:Int
    Field SMALL_HEIGHT:Int
    Field MEDIUM_WIDTH:Int
    Field MEDIUM_HEIGHT:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScreenInfo()
        Self.SMALL_WIDTH = 320
        Self.SMALL_HEIGHT = 240
        Self.MEDIUM_WIDTH = 800
        Self.MEDIUM_HEIGHT = 600
    End Method

    Method jinit_ScreenInfo:ScreenInfo()
        Self.jfields_ScreenInfo()
        Return Self
    End Method
End Type

Type ScreenInfo_S
    Global jinst:ScreenInfo_S
    Field instance:ScreenInfo

    Function jc:ScreenInfo_S()
        If jinst = Null Then
            jinst = New ScreenInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScreenInfo.jinit_ScreenInfo()
    End Method
    

    Function getInstance:ScreenInfo()
        Return ScreenInfo_S.jc().instance
    End Function
End Type

