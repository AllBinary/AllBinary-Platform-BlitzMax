' Generated Code Do Not Modify
' package org.allbinary.content
' juses LogUtil StdUtil ABHashtable Command Intent ResourceUtil CommonStrings Exception Uri

Type CommandUriAction Extends JObject
    Field logUtil_t:LogUtil
    Field hashtable_CommandUriAction:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandUriAction()
        Self.logUtil_t = LogUtil_S.getInstance()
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
            Local intent_l:Intent = Self.getIntent(command_l)
            ResourceUtil_S.getInstance().getContext().startActivity(intent_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.PROCESS, e)
        End Try
    End Method
    

    Method getIntent:Intent(command_l:Command)
        Local url:String = String(Self.hashtable_CommandUriAction.get(command_l))
        Local uri_l:Uri = Uri_S.parse(url)
        Local intent_l:Intent = New Intent.jinit_Intent(Intent_S.jc().ACTION_VIEW, uri_l)
        Return intent_l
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

