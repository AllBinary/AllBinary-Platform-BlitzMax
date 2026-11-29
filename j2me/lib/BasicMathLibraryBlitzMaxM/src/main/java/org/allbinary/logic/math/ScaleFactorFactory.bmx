' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses

Type ScaleFactorFactory Extends JObject
    Field DEFAULT_SCALE_FACTOR:Int
    Field DEFAULT_SCALE_VALUE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScaleFactorFactory()
        Self.DEFAULT_SCALE_FACTOR = 10
        Self.DEFAULT_SCALE_VALUE = 1024
    End Method

    Method jinit_ScaleFactorFactory:ScaleFactorFactory()
        Self.jfields_ScaleFactorFactory()
        Return Self
    End Method
End Type

Type ScaleFactorFactory_S
    Global jinst:ScaleFactorFactory_S
    Field instance:ScaleFactorFactory

    Function jc:ScaleFactorFactory_S()
        If jinst = Null Then
            jinst = New ScaleFactorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScaleFactorFactory.jinit_ScaleFactorFactory()
    End Method
    

    Function getInstance:ScaleFactorFactory()
        Return ScaleFactorFactory_S.jc().instance
    End Function
End Type

