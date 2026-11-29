' Generated Code Do Not Modify
' package org.allbinary
' juses

Type AppletUtil Extends JObject
    

    Method jinit_AppletUtil:AppletUtil()
        Return Self
    End Method
End Type

Type AppletUtil_S
    Global jinst:AppletUtil_S

    Function jc:AppletUtil_S()
        If jinst = Null Then
            jinst = New AppletUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isAppletLoader:Int(anyType:Object)
        Return False
    End Function
End Type

