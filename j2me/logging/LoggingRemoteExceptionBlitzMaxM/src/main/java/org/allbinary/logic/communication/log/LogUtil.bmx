' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses TimeDelayHelper AbeClientInformationInterface StringMaker Log XmlRpcException IOException CommonStrings LogFormatUtil JSystem RuntimeException ABHashtable CommonSeps SpecialMessageUtil XmlRpcRemoteLogClient Throwable

Type LogUtil Extends JObject
    Field MESSAGE_LogUtil:String
    Field isFirstException_LogUtil:Int
    Field timeDelayHelper_LogUtil_t:TimeDelayHelper
    Field abeClientInformation:AbeClientInformationInterface
    Field stringBuffer_LogUtil:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUtil()
        Self.MESSAGE_LogUtil = "message"
        Self.isFirstException_LogUtil = True
        Self.timeDelayHelper_LogUtil_t = New TimeDelayHelper.jinit_TimeDelayHelper(200000)
        Self.stringBuffer_LogUtil = New StringMaker.jinit_StringMaker()
    End Method
    

    Method jinit_LogUtil:LogUtil()
        Self.jfields_LogUtil()
        Return Self
    End Method
    

    Method putL(log_l:Log)
        If log_l = Null Then
            Return
        End If
        Local specialMessage:String = log_l.getSpecialMessage()
        Local anyType:Object = log_l.getObject()
        Local functionName:String = log_l.getFunctionName()
        Local exception:Object = log_l.getThrowable()
        Self.put(specialMessage, anyType, functionName, exception)
    End Method
    

    Method putF(specialMessage:String, anyType:Object, functionName:String)
    End Method
    

    Method putFS(specialMessage:String, className:String, functionName:String)
    End Method
    

    Method put(specialMessage:String, anyType:Object, functionName:String, exception:Object)
        If exception <> Null Then
            If (JR.className(exception)).Compare("XmlRpcException".getName()) = 0 Then
                Return
            End If
            If (JR.className(exception)).Compare("IOException".getName()) = 0 Then
                Return
            End If
            If Self.isFirstException_LogUtil Or Self.timeDelayHelper_LogUtil_t.isTimeTNT() Then
                Local className:String = CommonStrings_S.getInstance().EMPTY
                Self.isFirstException_LogUtil = False
                If (anyType <> Null) And (JR.className(anyType) <> Null) Then
                    className = JR.newString(JR.className(anyType))
                End If
                Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception)
                Try
                    JR.out_println("Eeeek")
                    If Self.abeClientInformation = Null Then
                        Throw New RuntimeException.jinit_RuntimeException()
                    End If
                    Local hashtable:ABHashtable = Self.abeClientInformation.toHashtable()
                    Self.stringBuffer_LogUtil.delete_(0, Self.stringBuffer_LogUtil.length())
                    Self.stringBuffer_LogUtil.append(message)
                    Self.stringBuffer_LogUtil.append(CommonSeps_S.getInstance().SPACE)
                    Self.stringBuffer_LogUtil.append(SpecialMessageUtil_S.getInstance().get())
                    hashtable.put(Self.MESSAGE_LogUtil, Self.stringBuffer_LogUtil.toString())
                    New XmlRpcRemoteLogClient.jinit_XmlRpcRemoteLogClient(Self.abeClientInformation).get(hashtable)
                Catch e:Throwable
                    JR.out_println("Exception")
                    e.printStackTrace()
                End Try
            End If
        End If
    End Method
End Type

Type LogUtil_S
    Global jinst:LogUtil_S
    Field instance:LogUtil

    Function jc:LogUtil_S()
        If jinst = Null Then
            jinst = New LogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogUtil.jinit_LogUtil()
    End Method
    

    Function getInstance:LogUtil()
        Return LogUtil_S.jc().instance
    End Function
End Type

