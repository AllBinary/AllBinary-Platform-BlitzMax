' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses AbPath

Type AbPathUtil Extends JObject
    Field NO_ABPATH:AbPath

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbPathUtil()
        Self.NO_ABPATH = AbPath_S.createAbPath()
    End Method

    Method jinit_AbPathUtil:AbPathUtil()
        Self.jfields_AbPathUtil()
        Return Self
    End Method
End Type

Type AbPathUtil_S
    Global jinst:AbPathUtil_S
    Field instance:AbPathUtil

    Function jc:AbPathUtil_S()
        If jinst = Null Then
            jinst = New AbPathUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbPathUtil.jinit_AbPathUtil()
    End Method
    

    Function getInstance:AbPathUtil()
        Return AbPathUtil_S.jc().instance
    End Function
End Type

