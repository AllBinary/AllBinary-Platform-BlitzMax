' Generated Code Do Not Modify
' package org.allbinary.view
' juses DisplayInfoSingleton StaticViewPosition ViewPositionBase

Type CenterStaticViewPositionFactory Extends JObject
    

    Method jinit_CenterStaticViewPositionFactory:CenterStaticViewPositionFactory()
        Return Self
    End Method
    

    Method getInstance:ViewPositionBase(z:Int)
        Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local jhaN68161:Int = (displayInfoSingleton_l.getLastWidth() Sar 1); Return New StaticViewPosition.jinit_StaticViewPosition(jhaN68161, (displayInfoSingleton_l.getLastHeight() Sar 1), z)
    End Method
End Type

Type CenterStaticViewPositionFactory_S
    Global jinst:CenterStaticViewPositionFactory_S

    Function jc:CenterStaticViewPositionFactory_S()
        If jinst = Null Then
            jinst = New CenterStaticViewPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

