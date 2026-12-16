' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Exception PreLogUtil CommonStrings

Type ForcedLogUtil Extends JObject

    Method jinit_ForcedLogUtil:ForcedLogUtil()
        Return Self
    End Method
End Type

Type ForcedLogUtil_S
    Global jinst:ForcedLogUtil_S

    Function jc:ForcedLogUtil_S()
        If jinst = Null Then
            jinst = New ForcedLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function log(message:String, anyType:Object)
        Try
            Throw New Exception.jinit_Exception(message)
        Catch e:Exception
            PreLogUtil_S.putOE(CommonStrings_S.getInstance().EXCEPTION_t, anyType, "log", e)
        End Try
    End Function
End Type

