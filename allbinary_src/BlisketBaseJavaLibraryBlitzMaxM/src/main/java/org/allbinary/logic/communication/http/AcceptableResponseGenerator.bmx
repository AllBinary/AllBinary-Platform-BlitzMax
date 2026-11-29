' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses LogUtil CommonStrings AcceptableResponseUtil LogConfigTypes LogConfigTypeFactory Exception HttpServletRequest

Type AcceptableResponseGenerator Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AcceptableResponseGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AcceptableResponseGenerator:AcceptableResponseGenerator()
        Self.jfields_AcceptableResponseGenerator()
        Return Self
    End Method
    

    Method get:String(httpServletRequest_l:HttpServletRequest)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local acceptableResponseUtil_l:AcceptableResponseUtil = AcceptableResponseUtil_S.getInstance()
            Local acceptable:String = httpServletRequest_l.getHeader("accept")
            Local result:String = acceptableResponseUtil_l.getTagName(0)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTP) Then
                Self.logUtil_t.putF("Request Type: " + acceptable, Self, commonStrings_l.GET)
            End If
            If acceptable <> Null Then
                Local size:Int = acceptableResponseUtil_l.size()
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    If (acceptable).Compare(acceptableResponseUtil_l.get(index)) = 0 Then
                        result = acceptableResponseUtil_l.getTagName(index)
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTP) Then
                Self.logUtil_t.putF("Response Type: " + result, Self, commonStrings_l.GET)
            End If
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET, e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type AcceptableResponseGenerator_S
    Global jinst:AcceptableResponseGenerator_S
    Field instance:AcceptableResponseGenerator

    Function jc:AcceptableResponseGenerator_S()
        If jinst = Null Then
            jinst = New AcceptableResponseGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AcceptableResponseGenerator.jinit_AcceptableResponseGenerator()
    End Method
    

    Function getInstance:AcceptableResponseGenerator()
        Return AcceptableResponseGenerator_S.jc().instance
    End Function
End Type

