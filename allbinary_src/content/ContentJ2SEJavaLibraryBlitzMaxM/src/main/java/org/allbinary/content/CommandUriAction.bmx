' Generated Code Do Not Modify
' package org.allbinary.content
' juses LogUtil CommonStrings StdUtil ABHashtable Command Exception Intent

Type CommandUriAction Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field hashtable_CommandUriAction:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandUriAction()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.hashtable_CommandUriAction = StdUtil_S.getInstance().createHashtable()
    End Method

    Method jinit_CommandUriAction:CommandUriAction()
        Self.jfields_CommandUriAction()
        Return Self
    End Method
    

    Method add(command_l:Command, url:String)
        Self.hashtable_CommandUriAction.put(command_l, url)
    End Method
    

    Method process(command_l:Command)
        Try
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
    

    Method getIntent:Intent(command_l:Command)
        Local url:String = String(Self.hashtable_CommandUriAction.get(command_l))
        Return Self.intent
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

