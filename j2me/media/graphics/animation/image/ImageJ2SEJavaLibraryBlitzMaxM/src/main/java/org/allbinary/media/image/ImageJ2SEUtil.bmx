' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Color

Type ImageJ2SEUtil Extends JObject
    Field TRANSPARENT_COLOR:Color

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageJ2SEUtil()
        Self.TRANSPARENT_COLOR = New Color.jinit_Color(0, 0, 0, 0)
    End Method

    Method jinit_ImageJ2SEUtil:ImageJ2SEUtil()
        Self.jfields_ImageJ2SEUtil()
        Return Self
    End Method
End Type

Type ImageJ2SEUtil_S
    Global jinst:ImageJ2SEUtil_S
    Field instance:ImageJ2SEUtil

    Function jc:ImageJ2SEUtil_S()
        If jinst = Null Then
            jinst = New ImageJ2SEUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageJ2SEUtil.jinit_ImageJ2SEUtil()
    End Method
    

    Function getInstance:ImageJ2SEUtil()
        Return ImageJ2SEUtil_S.jc().instance
    End Function
End Type

