' Generated Code Do Not Modify
' package org.allbinary.content
' juses LogUtil Command

Type CommandUriAction Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandUriAction()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_CommandUriAction:CommandUriAction()
        Self.jfields_CommandUriAction()
        Return Self
    End Method
    

    Method add(command_l:Command, url:String)
    End Method
    

    Method process(command_l:Command)
    End Method
End Type

Type CommandUriAction_S
    Global jinst:CommandUriAction_S
    Field instance:CommandUriAction

    Function jc:CommandUriAction_S()
        If jinst = Null Then
            jinst = New CommandUriAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommandUriAction.jinit_CommandUriAction()
    End Method
    

    Function getInstance:CommandUriAction()
        Return CommandUriAction_S.jc().instance
    End Function
End Type

