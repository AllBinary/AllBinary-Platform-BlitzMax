' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses LogUtil AboutCommandProcessor BasicArrayListD BasicArrayList Context Intent TsUtil CommonStrings ClassNotFoundException CommandListener Command Canvas

Type WebCommandProcessor Extends JObject
    Field logUtil_t:LogUtil
    Field aboutCommandProcessor_WebCommandProcessor_t:AboutCommandProcessor
    Field WEB_VIEW_ACTIVITY_WebCommandProcessor:String
    Field list:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WebCommandProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.aboutCommandProcessor_WebCommandProcessor_t = AboutCommandProcessor_S.getInstance()
        Self.WEB_VIEW_ACTIVITY_WebCommandProcessor = "org.allbinary.android.activity.WebViewActivity"
        Self.list = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_WebCommandProcessor:WebCommandProcessor()
        Self.jfields_WebCommandProcessor()
        Return Self
    End Method
    

    Method process(midletCommandListener:CommandListener, command_l:Command, canvas_l:Canvas)
        Try
            Local context_l:Context = Context(Self.aboutCommandProcessor_WebCommandProcessor_t.getContext())
            Local intent_l:Intent = New Intent.jinit_Intent(context_l, TsUtil_S.getInstance().getClassClassLoader(Self).loadClass(Self.WEB_VIEW_ACTIVITY_WebCommandProcessor))
            intent_l.putExtra(Self.aboutCommandProcessor_WebCommandProcessor_t.URL, String(Self.list.removeAt(0)))
            intent_l.setFlags(Intent_S.jc().FLAG_ACTIVITY_NEW_TASK)
            context_l.startActivity(intent_l)
        Catch e:ClassNotFoundException
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "process", e)
        End Try
    End Method
End Type

Type WebCommandProcessor_S
    Global jinst:WebCommandProcessor_S
    Field instance:WebCommandProcessor

    Function jc:WebCommandProcessor_S()
        If jinst = Null Then
            jinst = New WebCommandProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WebCommandProcessor.jinit_WebCommandProcessor()
    End Method
    

    Function getInstance:WebCommandProcessor()
        Return WebCommandProcessor_S.jc().instance
    End Function
End Type

