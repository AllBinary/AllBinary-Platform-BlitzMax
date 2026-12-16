' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses LogUtil NullUtil CommandForm InGameOptionsForm CommonStrings Exception CommandListener Init BasicColor

Type InGameOptionsFormFactory Extends JObject
    Field logUtil_t:LogUtil
    Field SINGLETON_InGameOptionsFormFactory:CommandForm

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InGameOptionsFormFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.SINGLETON_InGameOptionsFormFactory = CommandForm_S.getNullCommandForm()
    End Method

    Method jinit_InGameOptionsFormFactory:InGameOptionsFormFactory()
        Self.jfields_InGameOptionsFormFactory()
        Return Self
    End Method
    

    Method init(commandListener_l:CommandListener, initInterface:Init, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Try
            If Self.SINGLETON_InGameOptionsFormFactory = CommandForm_S.getNullCommandForm() Then
                initInterface.init()
                Self.SINGLETON_InGameOptionsFormFactory = New InGameOptionsForm.jinit_InGameOptionsForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.INIT, e)
        End Try
    End Method
    

    Method get:CommandForm()
        Return Self.SINGLETON_InGameOptionsFormFactory
    End Method
End Type

Type InGameOptionsFormFactory_S
    Global jinst:InGameOptionsFormFactory_S
    Field instance:Object

    Function jc:InGameOptionsFormFactory_S()
        If jinst = Null Then
            jinst = New InGameOptionsFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:InGameOptionsFormFactory()
        If InGameOptionsFormFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            InGameOptionsFormFactory_S.jc().instance = New InGameOptionsFormFactory.jinit_InGameOptionsFormFactory()
        End If
        Return InGameOptionsFormFactory(InGameOptionsFormFactory_S.jc().instance)
    End Function
End Type

