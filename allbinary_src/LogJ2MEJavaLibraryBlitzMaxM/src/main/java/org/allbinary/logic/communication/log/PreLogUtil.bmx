' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses NullUtil CommonStrings LogFormatUtil JSystem

Type PreLogUtil Extends JObject
    

    Method jinit_PreLogUtil:PreLogUtil()
        Return Self
    End Method
End Type

Type PreLogUtil_S
    Global jinst:PreLogUtil_S
    Field LOG_SUCCESS:String

    Function jc:PreLogUtil_S()
        If jinst = Null Then
            jinst = New PreLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LOG_SUCCESS = "org.allbinary: "
    End Method
    

    Function put(specialMessage:String, anyType:Object, functionName:String)
        PreLogUtil_S.putOE(specialMessage, anyType, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
    

    Function putOE(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = CommonStrings_S.getInstance().EMPTY
        If JR.className(anyType) <> Null Then
            className = JR.newString(JR.className(anyType))
        End If
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        JR.out_print(PreLogUtil_S.jc().LOG_SUCCESS)
        JR.out_println(message)
    End Function
    

    Function putS(specialMessage:String, className:String, functionName:String)
        PreLogUtil_S.putSE(specialMessage, className, functionName, NullUtil_S.getInstance().NULL_OBJECT)
    End Function
    

    Function putSE(specialMessage:String, className:String, functionName:String, exception:Object)
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        JR.out_print(PreLogUtil_S.jc().LOG_SUCCESS)
        JR.out_println(message)
    End Function
    

    Function getClassName:String(anyType:Object)
        Return JR.className(anyType)
    End Function
End Type

