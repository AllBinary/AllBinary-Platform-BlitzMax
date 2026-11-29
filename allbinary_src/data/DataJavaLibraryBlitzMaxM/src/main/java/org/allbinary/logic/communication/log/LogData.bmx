' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses AbPathData

Type LogData Extends JObject
    Field MAX:Long
    Field extension:String
    Field backupFileExt:String
    Field ALLBINARY:String
    Field NAME:String
    Field DESCRIPTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogData()
        Self.MAX = 5000000:Long
        Self.extension = "log"
        Self.backupFileExt = ((AbPathData_S.getInstance().EXTENSION_SEP + "bak") + AbPathData_S.getInstance().EXTENSION_SEP) + "txt"
        Self.ALLBINARY = "allbinary"
        Self.NAME = "LOG_NAME"
        Self.DESCRIPTION = "LOG_DESCRIPTION"
    End Method

    Method jinit_LogData:LogData()
        Self.jfields_LogData()
        Return Self
    End Method
End Type

Type LogData_S
    Global jinst:LogData_S

    Function jc:LogData_S()
        If jinst = Null Then
            jinst = New LogData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

