' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses NullUtil RuntimeException

Type PreLogUtil Extends JObject
    

    Method jinit_PreLogUtil:PreLogUtil()
        Return Self
    End Method
End Type

Type PreLogUtil_S
    Global jinst:PreLogUtil_S

    Function jc:PreLogUtil_S()
        If jinst = Null Then
            jinst = New PreLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function put(specialMessage:String, anyType:Object, functionName:String)
        PreLogUtil_S.putOE(specialMessage, anyType, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
    

    Function putOE(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
    

    Function putSE(specialMessage:String, className:String, functionName:String, exception:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Function
End Type

