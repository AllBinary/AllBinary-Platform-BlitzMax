' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses LogUtil GameOptionsForm CommonStrings CommandForm Exception CommandListener BasicColor

Type GameOptionsFormFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameOptionsFormFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GameOptionsFormFactory:GameOptionsFormFactory()
        Self.jfields_GameOptionsFormFactory()
        Return Self
    End Method
    

    Method init:CommandForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Try
            Return New GameOptionsForm.jinit_GameOptionsForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.INIT, e)
            Return CommandForm_S.getNullCommandForm()
        End Try
        Return Null
    End Method
End Type

Type GameOptionsFormFactory_S
    Global jinst:GameOptionsFormFactory_S
    Field instance:GameOptionsFormFactory

    Function jc:GameOptionsFormFactory_S()
        If jinst = Null Then
            jinst = New GameOptionsFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameOptionsFormFactory.jinit_GameOptionsFormFactory()
    End Method
    

    Function getInstance:GameOptionsFormFactory()
        Return GameOptionsFormFactory_S.jc().instance
    End Function
End Type

