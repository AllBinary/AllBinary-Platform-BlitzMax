' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColorUtil

Type BasicColorUtilFactory Extends JObject

    Method jinit_BasicColorUtilFactory:BasicColorUtilFactory()
        Return Self
    End Method
End Type

Type BasicColorUtilFactory_S
    Global jinst:BasicColorUtilFactory_S

    Function jc:BasicColorUtilFactory_S()
        If jinst = Null Then
            jinst = New BasicColorUtilFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:BasicColorUtil()
        Return BasicColorUtil_S.getInstance()
    End Function
End Type

