' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses AbPathData Exception

Type HttpRequestUtil Extends JObject
    

    Method jinit_HttpRequestUtil:HttpRequestUtil()
        Return Self
    End Method
    

    Method getLastSeparatorIndex:Int(requestPath:String)
        Local beginIndex:Int = JR.lastIndexOf(requestPath, AbPathData_S.getInstance().SEPARATOR)
        If beginIndex < 0 Then
            beginIndex = JR.lastIndexOf(requestPath, "\")
        End If
        Return beginIndex
    End Method
    

    Method generateFileName:String(requestPath:String)
        Local beginIndex:Int = Self.getLastSeparatorIndex(requestPath)
        If beginIndex < 0 Then
            Return requestPath
        Else
            Return (requestPath)[beginIndex + 1..]
        End If
        Return ""
    End Method
End Type

Type HttpRequestUtil_S
    Global jinst:HttpRequestUtil_S
    Field instance:HttpRequestUtil

    Function jc:HttpRequestUtil_S()
        If jinst = Null Then
            jinst = New HttpRequestUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HttpRequestUtil.jinit_HttpRequestUtil()
    End Method
    

    Function getInstance:HttpRequestUtil()
        Return HttpRequestUtil_S.jc().instance
    End Function
End Type

