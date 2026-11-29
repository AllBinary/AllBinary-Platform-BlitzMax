' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses CommonSeps

Type AbPathData Extends JObject
    Field EXTENSION_SEP:String
    Field SEPARATORCHAR:Int
    Field SEPARATOR:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbPathData()
        Self.EXTENSION_SEP = CommonSeps_S.getInstance().PERIOD
        Self.SEPARATORCHAR = Asc("/")
        Self.SEPARATOR = CommonSeps_S.getInstance().FORWARD_SLASH
    End Method
    

    Method jinit_AbPathData:AbPathData()
        Self.jfields_AbPathData()
        Return Self
    End Method
End Type

Type AbPathData_S
    Global jinst:AbPathData_S
    Field instance:AbPathData

    Function jc:AbPathData_S()
        If jinst = Null Then
            jinst = New AbPathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbPathData.jinit_AbPathData()
    End Method
    

    Function getInstance:AbPathData()
        Return AbPathData_S.jc().instance
    End Function
End Type

