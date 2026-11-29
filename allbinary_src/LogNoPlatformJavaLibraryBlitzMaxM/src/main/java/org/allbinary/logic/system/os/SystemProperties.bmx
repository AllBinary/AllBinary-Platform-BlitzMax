' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses RuntimeException

Type SystemProperties Extends JObject
    

    Method jinit_SystemProperties:SystemProperties()
        Return Self
    End Method
    

    Method getName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getArch:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getVersion:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getUserHomePath:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type SystemProperties_S
    Global jinst:SystemProperties_S
    Field instance:SystemProperties

    Function jc:SystemProperties_S()
        If jinst = Null Then
            jinst = New SystemProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SystemProperties.jinit_SystemProperties()
    End Method
    

    Function getInstance:SystemProperties()
        Return SystemProperties_S.jc().instance
    End Function
End Type

