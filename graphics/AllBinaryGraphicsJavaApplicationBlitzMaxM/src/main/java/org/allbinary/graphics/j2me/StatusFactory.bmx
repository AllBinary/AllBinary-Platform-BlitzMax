' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me
' juses LogUtil MyFrame

Type StatusFactory Extends JObject
    Field logUtil_t:LogUtil
    Field SETSTATUS_StatusFactory_f:String
    Field STATUS_LABEL_StatusFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StatusFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.SETSTATUS_StatusFactory_f = "setStatus"
        Self.STATUS_LABEL_StatusFactory = "Status: "
    End Method

    Method jinit_StatusFactory:StatusFactory()
        Self.jfields_StatusFactory()
        Return Self
    End Method
    

    Method setStatusNoLog(status:String)
        MyFrame_S.jc().statusJLabel.setText(status)
    End Method
    

    Method setStatus(status:String)
        Self.setStatusNoLog(status)
        Self.logUtil_t.putF(Self.STATUS_LABEL_StatusFactory + status, Self, Self.SETSTATUS_StatusFactory_f)
    End Method
End Type

Type StatusFactory_S
    Global jinst:StatusFactory_S
    Field instance:StatusFactory

    Function jc:StatusFactory_S()
        If jinst = Null Then
            jinst = New StatusFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StatusFactory.jinit_StatusFactory()
    End Method
    

    Function getInstance:StatusFactory()
        Return StatusFactory_S.jc().instance
    End Function
End Type

