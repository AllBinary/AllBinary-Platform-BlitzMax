' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses NullUtil LogFormatUtil

Type PreLogUtil Extends JObject
    

    Method jinit_PreLogUtil:PreLogUtil()
        Return Self
    End Method
End Type

Type PreLogUtil_S
    Global jinst:PreLogUtil_S
    Field LABEL:String

    Function jc:PreLogUtil_S()
        If jinst = Null Then
            jinst = New PreLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LABEL = "org.allbinary"
    End Method
    

    Function put(specialMessage:String, anyType:Object, functionName:String)
        PreLogUtil_S.putOE(specialMessage, anyType, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
    

    Function putOE(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = PreLogUtil_S.jc().LABEL
        Local actualClassName:String = JR.className(anyType)
        If actualClassName <> Null Then
            className = actualClassName
        End If
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        android_S.jc().util.Log.i(PreLogUtil_S.jc().LABEL, message)
    End Function
    

    Function putS(specialMessage:String, className:String, functionName:String)
        PreLogUtil_S.putSE(specialMessage, className, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
    

    Function putSE(specialMessage:String, className:String, functionName:String, exception:Object)
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        android_S.jc().util.Log.i(className, message)
    End Function
End Type

