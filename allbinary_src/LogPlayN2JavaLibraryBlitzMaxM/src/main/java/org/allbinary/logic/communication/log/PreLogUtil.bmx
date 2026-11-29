' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses CommonStrings StringMaker CommonSeps StringUtil LogFormatUtil PlayN Throwable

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
        Local className:String = PreLogUtil_S.getClassName(anyType)
        If className = Null Then
            className = CommonStrings_S.getInstance().EMPTY
        End If
        className = New StringMaker.jinit_StringMaker().append(className).append(CommonSeps_S.getInstance().FORWARD_SLASH).append(StringUtil_S.getInstance().toString(anyType)).toString()
        Local message:String = LogFormatUtil_S.getInstance().getS(className, functionName, specialMessage)
        PlayN_S.getInstance().log().debug(PreLogUtil_S.jc().LOG_SUCCESS + message)
    End Function
    

    Function putOE(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        Local className:String = PreLogUtil_S.getClassName(anyType)
        If className = Null Then
            className = CommonStrings_S.getInstance().EMPTY
        End If
        className = New StringMaker.jinit_StringMaker().append(className).append(CommonSeps_S.getInstance().FORWARD_SLASH).append(StringUtil_S.getInstance().toString(anyType)).toString()
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        PlayN_S.getInstance().log().error(PreLogUtil_S.jc().LOG_SUCCESS + message, Throwable(exception))
    End Function
    

    Function putS(specialMessage:String, className:String, functionName:String)
        Local message:String = LogFormatUtil_S.getInstance().getS(className, functionName, specialMessage)
        PlayN_S.getInstance().log().debug(PreLogUtil_S.jc().LOG_SUCCESS + message)
    End Function
    

    Function putSE(specialMessage:String, className:String, functionName:String, exception:Object)
        Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
        PlayN_S.getInstance().log().error(PreLogUtil_S.jc().LOG_SUCCESS + message, Throwable(exception))
    End Function
    

    Function getClassName:String(anyType:Object) Abstract
End Type

