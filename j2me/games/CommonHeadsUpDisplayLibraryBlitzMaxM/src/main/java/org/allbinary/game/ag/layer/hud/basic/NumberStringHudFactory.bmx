' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses NullUtil NumberStringHud StringUtil BasicHudFactory BasicColorFactory LogUtil CommonStrings RuntimeException Exception

Type NumberStringHudFactory Extends JObject
    Field NULL_NUMBER_STRING_HUD:NumberStringHud

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NumberStringHudFactory()
        Self.NULL_NUMBER_STRING_HUD = Self.createHud()
    End Method

    Method jinit_NumberStringHudFactory:NumberStringHudFactory()
        Self.jfields_NumberStringHudFactory()
        Return Self
    End Method
    

    Method createHud:NumberStringHud()
        Try
            Local jhaN69492:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN69520:Int = BasicHudFactory_S.getInstance().ABSOLUTE; Return New NumberStringHud.jinit_NumberStringHud(jhaN69492, 9, jhaN69520, 1, 0, BasicColorFactory_S.getInstance().NULL_COLOR)
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Method
End Type

Type NumberStringHudFactory_S
    Global jinst:NumberStringHudFactory_S
    Field instance:Object

    Function jc:NumberStringHudFactory_S()
        If jinst = Null Then
            jinst = New NumberStringHudFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance()
    End Method
    

    Function getInstance:NumberStringHudFactory()
        If Object(NumberStringHudFactory_S.jc().instance) = Object(NullUtil_S.getInstance()) Then
            NumberStringHudFactory_S.jc().instance = New NumberStringHudFactory.jinit_NumberStringHudFactory()
        End If
        Return NumberStringHudFactory(NumberStringHudFactory_S.jc().instance)
    End Function
End Type

